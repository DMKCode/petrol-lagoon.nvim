local M = {}

---Build the full `{ colors, highlights }` table for the theme.
---@param opts PetrolLagoonConfig
function M.setup(opts)
  opts = opts or require("petrol-lagoon.config").options

  local colors = require("petrol-lagoon.colors").setup()
  opts.on_colors(colors)

  local c = colors
  local styles = opts.styles

  local float_bg = opts.transparent and c.none or (styles.floats == "transparent" and c.none or c.bg_float)
  local sidebar_bg = opts.transparent and c.none or (styles.sidebars == "transparent" and c.none or c.bg_sidebar)
  local normal_bg = opts.transparent and c.none or c.bg

  ---@type table<string, table>
  local hl = {}

  -- ============================================================
  -- Editor UI
  -- ============================================================
  hl.Normal = { fg = c.fg, bg = normal_bg }
  hl.NormalNC = { fg = c.fg, bg = opts.dim_inactive and (opts.transparent and c.none or c.bg_dark) or normal_bg }
  hl.NormalFloat = { fg = c.fg, bg = float_bg }
  hl.FloatBorder = { fg = c.border, bg = float_bg }
  hl.FloatTitle = { fg = c.purple2, bg = float_bg, bold = true }

  -- Used for filetypes listed in `opts.sidebars` (quickfix, help, trees, ...)
  hl.NormalSB = { fg = c.fg_sidebar, bg = sidebar_bg }

  hl.Cursor = { fg = c.bg, bg = c.bright_cyan }
  hl.lCursor = { link = "Cursor" }
  hl.CursorIM = { link = "Cursor" }
  hl.CursorLine = { bg = c.bg_highlight }
  hl.CursorColumn = { bg = c.bg_highlight }
  hl.ColorColumn = { bg = c.bg_highlight }

  hl.Visual = { bg = c.bg_visual }
  hl.VisualNOS = { bg = c.bg_visual }

  hl.Search = { bg = c.bg_search, fg = c.bg_search_fg }
  hl.IncSearch = { bg = c.bg_search, fg = c.bg_search_fg }
  hl.CurSearch = { link = "IncSearch" }
  hl.Substitute = { bg = c.red1, fg = c.bg }

  hl.LineNr = { fg = c.fg_gutter }
  hl.LineNrAbove = { fg = c.fg_gutter }
  hl.LineNrBelow = { fg = c.fg_gutter }
  hl.CursorLineNr = { fg = c.fg, bold = true }
  hl.CursorLineSign = { link = "SignColumn" }
  hl.SignColumn = { fg = c.fg_gutter, bg = normal_bg }
  hl.SignColumnSB = { fg = c.fg_gutter, bg = sidebar_bg }

  hl.StatusLine = { fg = c.fg, bg = c.bg_statusline }
  hl.StatusLineNC = opts.hide_inactive_statusline
    and { fg = c.fg_gutter, bg = c.none, underline = true, sp = c.border }
    or { fg = c.fg_gutter, bg = c.bg }

  hl.WinBar = { fg = c.fg_dark, bg = c.none }
  hl.WinBarNC = { fg = c.fg_gutter, bg = c.none }
  hl.WinSeparator = { fg = c.border, bg = c.none }
  hl.VertSplit = { link = "WinSeparator" }

  hl.TabLine = { fg = c.fg_gutter, bg = c.bg }
  hl.TabLineSel = { fg = c.fg, bg = c.bg_visual, bold = true }
  hl.TabLineFill = { bg = c.bg }

  hl.Pmenu = { fg = c.fg, bg = c.bg_popup }
  hl.PmenuSel = { fg = c.bg, bg = c.bg_visual }
  hl.PmenuSbar = { bg = c.fg_gutter }
  hl.PmenuThumb = { bg = c.fg }
  hl.PmenuKind = { fg = c.blue, bg = c.bg_popup }
  hl.PmenuKindSel = { fg = c.blue, bg = c.bg_visual }
  hl.PmenuExtra = { fg = c.fg_gutter, bg = c.bg_popup }
  hl.PmenuExtraSel = { fg = c.fg_gutter, bg = c.bg_visual }

  hl.Folded = { fg = c.fg_gutter, bg = c.bg }
  hl.FoldColumn = { fg = c.fg_gutter, bg = normal_bg }

  hl.MatchParen = { bg = c.fg_gutter, bold = true }

  hl.NonText = { fg = c.fg_gutter }
  hl.Whitespace = { fg = c.fg_gutter }
  hl.SpecialKey = { fg = c.fg_gutter }
  hl.EndOfBuffer = { fg = c.bg }
  hl.Conceal = { fg = c.fg_gutter }

  hl.Directory = { fg = c.blue }
  hl.Title = { fg = c.purple2, bold = true }

  hl.ErrorMsg = { fg = c.red1 }
  hl.WarningMsg = { fg = c.yellow }
  hl.MoreMsg = { fg = c.blue }
  hl.ModeMsg = { fg = c.green1 }
  hl.Question = { fg = c.green1 }

  hl.WildMenu = { fg = c.bg, bg = c.blue }
  hl.QuickFixLine = { bg = c.bg_highlight, bold = true }

  hl.healthError = { fg = c.red1 }
  hl.healthWarning = { fg = c.yellow }
  hl.healthSuccess = { fg = c.green1 }

  -- ============================================================
  -- Syntax (legacy/native groups, derived from the original vim file)
  -- ============================================================
  hl.Comment = vim.tbl_extend("force", { fg = c.comment }, styles.comments)

  hl.Constant = { fg = c.yellow }
  hl.String = { fg = c.green1 }
  hl.Character = { fg = c.green1 }
  hl.Number = { fg = c.yellow }
  hl.Boolean = { fg = c.yellow }
  hl.Float = { fg = c.yellow }

  hl.Identifier = vim.tbl_extend("force", { fg = c.blue }, styles.variables)
  hl.Function = vim.tbl_extend("force", { fg = c.blue }, styles.functions)

  hl.Statement = vim.tbl_extend("force", { fg = c.red }, styles.keywords)
  hl.Conditional = { link = "Statement" }
  hl.Repeat = { link = "Statement" }
  hl.Label = { link = "Statement" }
  hl.Keyword = vim.tbl_extend("force", { fg = c.red }, styles.keywords)
  hl.Exception = { fg = c.red1 }
  hl.Operator = { fg = c.fg_dark }

  hl.PreProc = { fg = c.purple }
  hl.Include = { link = "PreProc" }
  hl.Define = { link = "PreProc" }
  hl.Macro = { link = "PreProc" }
  hl.PreCondit = { link = "PreProc" }

  hl.Type = { fg = c.green }
  hl.StorageClass = { link = "Type" }
  hl.Structure = { link = "Type" }
  hl.Typedef = { link = "Type" }

  hl.Special = { fg = c.cyan }
  hl.SpecialChar = { link = "Special" }
  hl.Tag = { link = "Special" }
  hl.Delimiter = { fg = c.fg_dark }
  hl.SpecialComment = { fg = c.comment }
  hl.Debug = { fg = c.yellow2 }

  hl.Underlined = { fg = c.blue1, underline = true }
  hl.Ignore = { fg = c.bg }
  hl.Error = { fg = c.red1, bg = normal_bg }
  hl.Todo = { fg = c.yellow2, bg = normal_bg, bold = true }

  -- ============================================================
  -- Diff
  -- ============================================================
  hl.DiffAdd = { bg = c.diff.add, fg = c.bg }
  hl.DiffChange = { bg = c.diff.change, fg = c.bg }
  hl.DiffDelete = { bg = c.diff.delete, fg = c.bg }
  hl.DiffText = { bg = c.diff.text, fg = c.bg }
  hl.DiffAdded = { fg = c.git.add }
  hl.DiffRemoved = { fg = c.git.delete }
  hl.DiffFile = { fg = c.purple2 }
  hl.DiffIndexLine = { fg = c.fg_gutter }

  -- ============================================================
  -- Spelling
  -- ============================================================
  hl.SpellBad = { sp = c.red1, undercurl = true }
  hl.SpellCap = { sp = c.blue, undercurl = true }
  hl.SpellRare = { sp = c.purple2, undercurl = true }
  hl.SpellLocal = { sp = c.teal, undercurl = true }

  -- ============================================================
  -- Diagnostics
  -- ============================================================
  hl.DiagnosticError = { fg = c.error }
  hl.DiagnosticWarn = { fg = c.warning }
  hl.DiagnosticInfo = { fg = c.info }
  hl.DiagnosticHint = { fg = c.hint }
  hl.DiagnosticOk = { fg = c.ok }

  hl.DiagnosticVirtualTextError = { fg = c.error, bg = require("petrol-lagoon.util").blend(c.error, c.bg, 0.15) }
  hl.DiagnosticVirtualTextWarn = { fg = c.warning, bg = require("petrol-lagoon.util").blend(c.warning, c.bg, 0.15) }
  hl.DiagnosticVirtualTextInfo = { fg = c.info, bg = require("petrol-lagoon.util").blend(c.info, c.bg, 0.15) }
  hl.DiagnosticVirtualTextHint = { fg = c.hint, bg = require("petrol-lagoon.util").blend(c.hint, c.bg, 0.15) }

  hl.DiagnosticUnderlineError = { undercurl = true, sp = c.error }
  hl.DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning }
  hl.DiagnosticUnderlineInfo = { undercurl = true, sp = c.info }
  hl.DiagnosticUnderlineHint = { undercurl = true, sp = c.hint }

  hl.DiagnosticFloatingError = { fg = c.error, bg = float_bg }
  hl.DiagnosticFloatingWarn = { fg = c.warning, bg = float_bg }
  hl.DiagnosticFloatingInfo = { fg = c.info, bg = float_bg }
  hl.DiagnosticFloatingHint = { fg = c.hint, bg = float_bg }

  hl.DiagnosticSignError = { link = "DiagnosticError" }
  hl.DiagnosticSignWarn = { link = "DiagnosticWarn" }
  hl.DiagnosticSignInfo = { link = "DiagnosticInfo" }
  hl.DiagnosticSignHint = { link = "DiagnosticHint" }

  -- ============================================================
  -- LSP
  -- ============================================================
  hl.LspReferenceText = { bg = c.bg_highlight }
  hl.LspReferenceRead = { bg = c.bg_highlight }
  hl.LspReferenceWrite = { bg = c.bg_highlight, underline = true }
  hl.LspSignatureActiveParameter = { bg = c.bg_highlight, bold = true }
  hl.LspCodeLens = { fg = c.fg_gutter }
  hl.LspInlayHint = { fg = c.fg_gutter, bg = require("petrol-lagoon.util").blend(c.fg_gutter, c.bg, 0.12) }

  -- ============================================================
  -- Treesitter
  -- ============================================================
  hl["@comment"] = { link = "Comment" }
  hl["@error"] = { link = "Error" }

  hl["@variable"] = { fg = c.fg }
  hl["@variable.builtin"] = { fg = c.purple2, italic = true }
  hl["@variable.parameter"] = { fg = c.fg_dark }
  hl["@variable.member"] = { fg = c.cyan }

  hl["@constant"] = { link = "Constant" }
  hl["@constant.builtin"] = { fg = c.yellow, bold = true }
  hl["@constant.macro"] = { link = "PreProc" }

  hl["@string"] = { link = "String" }
  hl["@string.escape"] = { fg = c.cyan }
  hl["@string.special"] = { fg = c.cyan }
  hl["@string.regexp"] = { fg = c.teal }

  hl["@character"] = { link = "Character" }
  hl["@number"] = { link = "Number" }
  hl["@boolean"] = { link = "Boolean" }
  hl["@float"] = { link = "Float" }

  hl["@function"] = { link = "Function" }
  hl["@function.builtin"] = { fg = c.blue, italic = true }
  hl["@function.macro"] = { link = "PreProc" }
  hl["@function.method"] = { fg = c.blue }
  hl["@constructor"] = { fg = c.green }

  hl["@parameter"] = { link = "@variable.parameter" }
  hl["@keyword"] = { link = "Keyword" }
  hl["@keyword.function"] = vim.tbl_extend("force", { fg = c.red }, styles.keywords)
  hl["@keyword.operator"] = { fg = c.red }
  hl["@keyword.return"] = { fg = c.red, italic = true }
  hl["@conditional"] = { link = "Conditional" }
  hl["@repeat"] = { link = "Repeat" }
  hl["@label"] = { link = "Label" }
  hl["@operator"] = { link = "Operator" }
  hl["@exception"] = { link = "Exception" }

  hl["@punctuation.delimiter"] = { fg = c.fg_dark }
  hl["@punctuation.bracket"] = { fg = c.fg_dark }
  hl["@punctuation.special"] = { fg = c.cyan }

  hl["@type"] = { link = "Type" }
  hl["@type.builtin"] = { fg = c.green, italic = true }
  hl["@type.definition"] = { link = "Typedef" }
  hl["@storageclass"] = { link = "StorageClass" }
  hl["@attribute"] = { link = "PreProc" }
  hl["@field"] = { fg = c.cyan }
  hl["@property"] = { fg = c.cyan }

  hl["@namespace"] = { fg = c.purple2 }
  hl["@symbol"] = { fg = c.cyan }

  hl["@text"] = { fg = c.fg }
  hl["@text.strong"] = { bold = true }
  hl["@text.emphasis"] = { italic = true }
  hl["@text.underline"] = { underline = true }
  hl["@text.strike"] = { strikethrough = true }
  hl["@text.title"] = { link = "Title" }
  hl["@text.literal"] = { fg = c.green1 }
  hl["@text.uri"] = { fg = c.blue1, underline = true }
  hl["@text.reference"] = { fg = c.purple }
  hl["@text.todo"] = { link = "Todo" }
  hl["@text.note"] = { fg = c.info }
  hl["@text.warning"] = { fg = c.warning }
  hl["@text.danger"] = { fg = c.error }

  hl["@tag"] = { link = "Tag" }
  hl["@tag.attribute"] = { fg = c.yellow, italic = true }
  hl["@tag.delimiter"] = { fg = c.fg_dark }

  -- ============================================================
  -- Plugin integrations
  -- ============================================================
  local plugins = opts.plugins

  if plugins.telescope then
    hl.TelescopeNormal = { fg = c.fg, bg = sidebar_bg }
    hl.TelescopeBorder = { fg = c.border, bg = sidebar_bg }
    hl.TelescopePromptNormal = { fg = c.fg, bg = c.bg_popup }
    hl.TelescopePromptBorder = { fg = c.border, bg = c.bg_popup }
    hl.TelescopePromptTitle = { fg = c.bg, bg = c.red }
    hl.TelescopePreviewTitle = { fg = c.bg, bg = c.green1 }
    hl.TelescopeResultsTitle = { fg = c.bg, bg = c.blue }
    hl.TelescopeSelection = { bg = c.bg_highlight, fg = c.fg }
    hl.TelescopeMatching = { fg = c.cyan, bold = true }
  end

  if plugins.cmp then
    hl.CmpItemAbbr = { fg = c.fg }
    hl.CmpItemAbbrDeprecated = { fg = c.fg_gutter, strikethrough = true }
    hl.CmpItemAbbrMatch = { fg = c.cyan, bold = true }
    hl.CmpItemAbbrMatchFuzzy = { fg = c.cyan, bold = true }
    hl.CmpItemMenu = { fg = c.fg_gutter, italic = true }
    hl.CmpItemKindFunction = { fg = c.blue }
    hl.CmpItemKindMethod = { fg = c.blue }
    hl.CmpItemKindVariable = { fg = c.fg }
    hl.CmpItemKindKeyword = { fg = c.red }
    hl.CmpItemKindText = { fg = c.green1 }
    hl.CmpItemKindClass = { fg = c.green }
    hl.CmpItemKindInterface = { fg = c.green }
    hl.CmpItemKindModule = { fg = c.purple2 }
    hl.CmpItemKindProperty = { fg = c.cyan }
    hl.CmpItemKindSnippet = { fg = c.purple }
    hl.CmpItemKindConstant = { fg = c.yellow }
  end

  if plugins.gitsigns then
    hl.GitSignsAdd = { fg = c.git.add }
    hl.GitSignsChange = { fg = c.git.change }
    hl.GitSignsDelete = { fg = c.git.delete }
    hl.GitSignsCurrentLineBlame = { fg = c.fg_gutter, italic = true }
  end

  if plugins.nvim_tree then
    hl.NvimTreeNormal = { fg = c.fg_sidebar, bg = sidebar_bg }
    hl.NvimTreeWinSeparator = { fg = c.border, bg = sidebar_bg }
    hl.NvimTreeRootFolder = { fg = c.purple2, bold = true }
    hl.NvimTreeFolderIcon = { fg = c.blue }
    hl.NvimTreeFolderName = { fg = c.blue }
    hl.NvimTreeOpenedFolderName = { fg = c.blue, italic = true }
    hl.NvimTreeIndentMarker = { fg = c.fg_gutter }
    hl.NvimTreeGitDirty = { fg = c.git.change }
    hl.NvimTreeGitNew = { fg = c.git.add }
    hl.NvimTreeGitDeleted = { fg = c.git.delete }
    hl.NvimTreeSpecialFile = { fg = c.yellow2, underline = true }
    hl.NvimTreeExecFile = { fg = c.green1, bold = true }
  end

  if plugins.neo_tree then
    hl.NeoTreeNormal = { fg = c.fg_sidebar, bg = sidebar_bg }
    hl.NeoTreeNormalNC = { fg = c.fg_sidebar, bg = sidebar_bg }
    hl.NeoTreeDirectoryIcon = { fg = c.blue }
    hl.NeoTreeDirectoryName = { fg = c.blue }
    hl.NeoTreeRootName = { fg = c.purple2, bold = true }
    hl.NeoTreeGitAdded = { fg = c.git.add }
    hl.NeoTreeGitModified = { fg = c.git.change }
    hl.NeoTreeGitDeleted = { fg = c.git.delete }
  end

  if plugins.which_key then
    hl.WhichKey = { fg = c.red }
    hl.WhichKeyGroup = { fg = c.blue }
    hl.WhichKeyDesc = { fg = c.fg }
    hl.WhichKeySeparator = { fg = c.fg_gutter }
    hl.WhichKeyFloat = { bg = float_bg }
    hl.WhichKeyBorder = { fg = c.border, bg = float_bg }
  end

  if plugins.indent_blankline then
    hl.IblIndent = { fg = c.fg_gutter }
    hl.IblScope = { fg = c.cyan }
    hl.IndentBlanklineChar = { fg = c.fg_gutter }
    hl.IndentBlanklineContextChar = { fg = c.cyan }
  end

  if plugins.lazy then
    hl.LazyNormal = { fg = c.fg, bg = sidebar_bg }
    hl.LazyButton = { fg = c.fg, bg = c.bg_highlight }
    hl.LazyButtonActive = { fg = c.bg, bg = c.blue }
    hl.LazyH1 = { fg = c.bg, bg = c.purple2, bold = true }
    hl.LazyReasonPlugin = { fg = c.purple }
    hl.LazyCommit = { fg = c.yellow }
  end

  if plugins.mason then
    hl.MasonHeader = { fg = c.bg, bg = c.purple2, bold = true }
    hl.MasonHighlight = { fg = c.cyan }
    hl.MasonHighlightBlock = { fg = c.bg, bg = c.blue }
    hl.MasonMuted = { fg = c.fg_gutter }
  end

  if plugins.notify then
    hl.NotifyERRORBorder = { fg = c.red1 }
    hl.NotifyWARNBorder = { fg = c.yellow2 }
    hl.NotifyINFOBorder = { fg = c.blue }
    hl.NotifyDEBUGBorder = { fg = c.fg_gutter }
    hl.NotifyTRACEBorder = { fg = c.purple }
    hl.NotifyERRORIcon = { fg = c.red1 }
    hl.NotifyWARNIcon = { fg = c.yellow2 }
    hl.NotifyINFOIcon = { fg = c.blue }
    hl.NotifyERRORTitle = { fg = c.red1 }
    hl.NotifyWARNTitle = { fg = c.yellow2 }
    hl.NotifyINFOTitle = { fg = c.blue }
  end

  if plugins.trouble then
    hl.TroubleNormal = { fg = c.fg, bg = sidebar_bg }
    hl.TroubleText = { fg = c.fg }
    hl.TroubleCount = { fg = c.purple2, bg = c.bg_highlight }
    hl.TroubleIndent = { fg = c.fg_gutter }
    hl.TroubleFoldIcon = { fg = c.blue }
    hl.TroubleLocation = { fg = c.fg_gutter }
  end

  if plugins.bufferline then
    hl.BufferLineIndicatorSelected = { fg = c.bright_cyan }
    hl.BufferLineFill = { bg = c.bg_dark }
  end

  if plugins.dashboard then
    hl.DashboardHeader = { fg = c.blue }
    hl.DashboardCenter = { fg = c.fg }
    hl.DashboardShortcut = { fg = c.yellow2 }
    hl.DashboardFooter = { fg = c.comment, italic = true }
  end

  opts.on_highlights(hl, c)

  return { colors = c, highlights = hl }
end

return M
