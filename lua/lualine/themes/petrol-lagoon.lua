-- lualine.nvim theme for Petrol Lagoon.
-- Placed at lua/lualine/themes/petrol-lagoon.lua so lualine auto-discovers
-- it via `require('lualine').setup({ options = { theme = 'petrol-lagoon' } })`.

local c = require("petrol-lagoon.colors").setup()
local config = require("petrol-lagoon.config")
local bold = (config.options and config.options.lualine_bold) or false

local theme = {
  normal = {
    a = { fg = c.bg, bg = c.blue, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
    c = { fg = c.fg_dark, bg = c.bg_statusline },
  },
  insert = {
    a = { fg = c.bg, bg = c.green1, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
  },
  visual = {
    a = { fg = c.bg, bg = c.purple2, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
  },
  replace = {
    a = { fg = c.bg, bg = c.red1, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
  },
  command = {
    a = { fg = c.bg, bg = c.yellow2, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
  },
  terminal = {
    a = { fg = c.bg, bg = c.teal, gui = bold and "bold" or nil },
    b = { fg = c.fg, bg = c.bg_highlight },
  },
  inactive = {
    a = { fg = c.fg_gutter, bg = c.bg },
    b = { fg = c.fg_gutter, bg = c.bg },
    c = { fg = c.fg_gutter, bg = c.bg },
  },
}

return theme
