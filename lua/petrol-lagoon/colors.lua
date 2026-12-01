---@class PetrolLagoonPalette
-- All hex values below are taken directly from the original "Petrol Lagoon"
-- iTerm2 / vim colorscheme by mbadolato:
-- https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/vim/Petrol-Lagoon.vim
--
-- A handful of extra tones (bg_dark, bg_float, border, fg_dark, ...) are
-- derived so the palette covers everything a modern Neovim UI needs
-- (floats, popups, statuslines, diffs, git signs, diagnostics, terminal
-- ansi colors) while staying inside the same hue family as the original
-- 256-color/GUI scheme.

local M = {}

---@return PetrolLagoonPalette
function M.setup()
  local colors = {
    none = "NONE",

    -- Core background / foreground (straight from `hi Normal`)
    bg = "#0c1618",
    fg = "#c2d8d8",

    -- Derived background shades (sidebars, floats, popups, statusline)
    bg_dark = "#09120f",
    bg_dark1 = "#0a1012",
    bg_float = "#0f1b1d",
    bg_popup = "#132a2d",
    bg_sidebar = "#0a1517",
    bg_statusline = "#132a2d",
    bg_highlight = "#17393d", -- CursorLine / CursorColumn / Visual
    bg_visual = "#17393d",
    bg_search = "#e2c985", -- Search / IncSearch background
    bg_search_fg = "#0c1618",

    -- Derived foreground shades
    fg_dark = "#a0b8b8", -- Operator / Delimiter, used as a dimmer text tone
    fg_gutter = "#4d6467", -- Comment / LineNr / fold / inactive statusline
    fg_sidebar = "#a0b8b8",

    border = "#2c4d50",
    comment = "#4d6467",

    -- Accent / syntax colors (from the `hi` groups in the source scheme)
    cyan = "#66d9cd", -- Special / SpecialChar / Tag
    teal = "#3fc4b7", -- SpellLocal
    bright_cyan = "#35d0c0", -- Cursor background

    blue = "#5b9fc4", -- Identifier / Function / Directory / MoreMsg
    blue1 = "#7db8d8", -- Underlined / SpellCap

    purple = "#b5a7dd", -- PreProc / Include / Define / Macro / PreCondit
    purple2 = "#9d8ccc", -- Title / SpellRare

    green = "#8adaa8", -- Type / StorageClass / Structure / Typedef
    green1 = "#6cc48e", -- String / Character / Question / ModeMsg

    yellow = "#d1b366", -- Constant / Number / Boolean / Float
    yellow2 = "#e2c985", -- Todo / Debug / WarningMsg / Search bg

    red = "#ec8f88", -- Statement / Conditional / Keyword (softer salmon red)
    red1 = "#e0736e", -- Error / Exception / ErrorMsg / DiffDelete (stronger red)

    magenta = "#b5a7dd", -- alias of purple, kept for plugins expecting `magenta`
    orange = "#d1b366", -- the scheme has no distinct orange; reuse yellow

    white = "#c2d8d8",
  }

  -- Diagnostics (mapped onto the closest existing hues)
  colors.error = colors.red1
  colors.warning = colors.yellow2
  colors.info = colors.blue
  colors.hint = colors.teal
  colors.ok = colors.green1

  -- Git signs
  colors.git = {
    add = colors.green1,
    change = colors.yellow,
    delete = colors.red1,
    conflict = colors.purple2,
    ignore = colors.fg_gutter,
    untracked = colors.teal,
  }

  -- Diff groups (matches `hi DiffAdd/DiffChange/DiffDelete/DiffText` in the
  -- source, which use these colors as backgrounds)
  colors.diff = {
    add = colors.green1,
    change = colors.yellow,
    delete = colors.red1,
    text = colors.blue,
  }

  -- 16 terminal ANSI colors. The original vim file does not define
  -- g:terminal_color_*, so these are built from the rest of the palette
  -- using the conventional 0-15 ANSI ordering.
  colors.terminal = {
    colors.bg, -- 0  black
    colors.red1, -- 1  red
    colors.green1, -- 2  green
    colors.yellow, -- 3  yellow
    colors.blue, -- 4  blue
    colors.purple, -- 5  magenta
    colors.cyan, -- 6  cyan
    colors.fg, -- 7  white
    colors.fg_gutter, -- 8  bright black
    colors.red, -- 9  bright red
    colors.green, -- 10 bright green
    colors.yellow2, -- 11 bright yellow
    colors.blue1, -- 12 bright blue
    colors.purple2, -- 13 bright magenta
    colors.bright_cyan, -- 14 bright cyan
    "#e8f2f2", -- 15 bright white
  }

  return colors
end

return M
