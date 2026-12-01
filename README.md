# petrol-lagoon.nvim

A dark, aquatic Neovim colorscheme, ported from the **Petrol Lagoon** iTerm2/Vim
color scheme from [mbadolato/iTerm2-Color-Schemes](https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/vim/Petrol-Lagoon.vim).

The plugin itself is structured after [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim):
a Lua palette module, a config module with `on_colors`/`on_highlights` hooks,
Treesitter + LSP highlight groups, common plugin integrations, and a
`lualine` theme — but every color value in it comes straight from the
original Petrol Lagoon palette (with a small number of derived shades added
for things the original 16/syntax-color scheme never had to define, like
floating windows or git signs).

## Preview

| Background | Foreground | Accent (cyan) | Accent (blue) | Accent (red) |
| ---------- | ---------- | -------------- | -------------- | ------------- |
| `#0c1618`  | `#c2d8d8`  | `#66d9cd`       | `#5b9fc4`       | `#ec8f88`      |

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "yourname/petrol-lagoon.nvim",
  -- or, if you're just testing it locally:
  -- dir = "~/path/to/petrol-lagoon.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false,
    terminal_colors = true,
  },
  config = function(_, opts)
    require("petrol-lagoon").setup(opts)
    vim.cmd.colorscheme("petrol-lagoon")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use({
  "yourname/petrol-lagoon.nvim",
  config = function()
    require("petrol-lagoon").setup()
    vim.cmd.colorscheme("petrol-lagoon")
  end,
})
```

### Manual

Drop this folder into `~/.config/nvim/pack/plugins/start/petrol-lagoon.nvim`
(or anywhere on your `runtimepath`), then:

```vim
colorscheme petrol-lagoon
```

## Configuration

All options are optional — call `setup()` before applying the colorscheme if
you want to override any of them:

```lua
require("petrol-lagoon").setup({
  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
    sidebars = "dark",      -- "dark" | "transparent"
    floats = "dark",        -- "dark" | "transparent"
  },
  sidebars = { "qf", "help", "terminal", "packer" },
  transparent = false,          -- let your terminal bg show through
  dim_inactive = false,
  hide_inactive_statusline = false,
  terminal_colors = true,       -- set g:terminal_color_0..15
  lualine_bold = false,
  plugins = {
    telescope = true,
    cmp = true,
    gitsigns = true,
    nvim_tree = true,
    neo_tree = true,
    which_key = true,
    indent_blankline = true,
    lazy = true,
    mason = true,
    notify = true,
    trouble = true,
    bufferline = true,
    dashboard = true,
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})

vim.cmd.colorscheme("petrol-lagoon")
```

## lualine

A matching [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) theme
ships at `lua/lualine/themes/petrol-lagoon.lua` and is picked up automatically:

```lua
require("lualine").setup({
  options = { theme = "petrol-lagoon" },
})
```

## Palette

| Name          | Hex       | Used for                                      |
| ------------- | --------- | ---------------------------------------------- |
| `bg`          | `#0c1618` | Editor background                              |
| `fg`          | `#c2d8d8` | Editor foreground                               |
| `bg_highlight`| `#17393d` | CursorLine / Visual selection                   |
| `fg_gutter`   | `#4d6467` | Comments / line numbers / folds                 |
| `fg_dark`     | `#a0b8b8` | Operators / delimiters                          |
| `cyan`        | `#66d9cd` | Special chars, tags, treesitter fields          |
| `teal`        | `#3fc4b7` | SpellLocal, hints                               |
| `bright_cyan` | `#35d0c0` | Cursor                                          |
| `blue`        | `#5b9fc4` | Identifiers, functions, info diagnostics        |
| `blue1`       | `#7db8d8` | Underlined text, links                          |
| `purple`      | `#b5a7dd` | Preprocessor / includes / macros                |
| `purple2`     | `#9d8ccc` | Titles, namespaces                              |
| `green`       | `#8adaa8` | Types                                            |
| `green1`      | `#6cc48e` | Strings, git add, ok diagnostics                |
| `yellow`      | `#d1b366` | Constants / numbers                             |
| `yellow2`     | `#e2c985` | Todo, search, warnings                          |
| `red`         | `#ec8f88` | Keywords / statements                           |
| `red1`        | `#e0736e` | Errors, exceptions                              |

See [`lua/petrol-lagoon/colors.lua`](lua/petrol-lagoon/colors.lua) for the
full palette, including derived UI shades and the 16-color terminal ANSI
mapping.

## Credits

- [mbadolato/iTerm2-Color-Schemes](https://github.com/mbadolato/iTerm2-Color-Schemes) — original Petrol Lagoon palette.
- [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim) — structural inspiration for this plugin's layout and config API.

## License

MIT
