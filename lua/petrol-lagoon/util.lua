local M = {}

---Convert a "#rrggbb" string into separate 0-255 r,g,b numbers.
---@param hex string
local function hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

---Blend `fg` towards `bg` by `alpha` (0 = bg, 1 = fg).
---@param fg string
---@param bg string
---@param alpha number
function M.blend(fg, bg, alpha)
  local fr, fg_, fb = hex_to_rgb(fg)
  local br, bgg, bb = hex_to_rgb(bg)

  local function clamp(v)
    return math.floor(math.min(math.max(v, 0), 255) + 0.5)
  end

  local r = clamp((alpha * fr) + ((1 - alpha) * br))
  local g = clamp((alpha * fg_) + ((1 - alpha) * bgg))
  local b = clamp((alpha * fb) + ((1 - alpha) * bb))

  return string.format("#%02x%02x%02x", r, g, b)
end

---Darken `hex` towards black by `amount` (0-1).
function M.darken(hex, amount)
  return M.blend(hex, "#000000", 1 - amount)
end

---Lighten `hex` towards white by `amount` (0-1).
function M.lighten(hex, amount)
  return M.blend(hex, "#ffffff", 1 - amount)
end

---Apply a table of { GroupName = { fg=, bg=, ... } } via nvim_set_hl.
---@param highlights table<string, table>
function M.set_highlights(highlights)
  for group, hl in pairs(highlights) do
    -- Allow `{ link = "Other Group" }` shorthand alongside real attributes.
    vim.api.nvim_set_hl(0, group, hl)
  end
end

---Push the theme's 16 ANSI colors into g:terminal_color_0..15 so that
---:terminal (and anything reading termguicolors) matches the theme.
---@param colors PetrolLagoonPalette
function M.set_terminal_colors(colors)
  for i, color in ipairs(colors.terminal) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

---Give filetypes listed in `opts.sidebars` (quickfix, help, file trees, ...)
---the dedicated NormalSB/SignColumnSB background, via winhighlight, instead
---of the main editor background.
---@param sidebars string[]
local function setup_sidebars(sidebars)
  local group = vim.api.nvim_create_augroup("PetrolLagoonSidebars", { clear = true })
  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = sidebars,
    callback = function()
      vim.opt_local.winhighlight:append("Normal:NormalSB,SignColumn:SignColumnSB")
    end,
  })
end

---Main entrypoint used by both `require("petrol-lagoon").load()` and
---`colors/petrol-lagoon.vim`.
function M.load()
  local config = require("petrol-lagoon.config")
  local theme = require("petrol-lagoon.theme")

  -- Make sure options exist even if the user never called `setup()`.
  config.options = config.options or config.extend()

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  vim.o.termguicolors = true
  vim.g.colors_name = "petrol-lagoon"
  vim.o.background = "dark"

  local result = theme.setup(config.options)

  M.set_highlights(result.highlights)

  if config.options.terminal_colors then
    M.set_terminal_colors(result.colors)
  end

  if config.options.sidebars and #config.options.sidebars > 0 then
    setup_sidebars(config.options.sidebars)
  end

  vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "petrol-lagoon" })
end

return M
