-- Cursor Dark theme for Neovim
-- Extracted from Cursor IDE's theme-cursor extension

local M = {}

function M.setup()
  -- Define Cursor Dark colors
  -- Note: Neovim doesn't support alpha, so we approximate with solid colors
  local colors = {
    -- Base colors
    bg = "#181818",
    bg_dark = "#141414",
    bg_highlight = "#262626",
    bg_selection = "#404040",
    fg = "#E4E4E4",
    fg_dark = "#d6d6dd",
    fg_muted = "#6e6e6e",  -- approximation of #E4E4E45E on dark bg
    
    -- Syntax colors
    red = "#FC6B83",
    orange = "#efb080",
    yellow = "#f8c762",
    gold = "#ebc88d",
    green = "#a8cc7c",
    green_bright = "#3FA266",
    cyan = "#82D2CE",
    blue = "#87c3ff",
    blue_dark = "#81A1C1",
    purple = "#AAA0FA",
    pink = "#e394dc",
    magenta = "#B48EAD",
    
    -- UI colors
    border = "#333333",  -- approximation of #E4E4E413 on dark bg
    error = "#E34671",
    warning = "#F1B467",
    info = "#88C0D0",
    hint = "#70B489",
    
    -- Git colors
    git_add = "#3FA266",
    git_change = "#D2943E",
    git_delete = "#E34671",
    
    -- Diff backgrounds (solid approximations)
    diff_add_bg = "#1a2e1a",
    diff_change_bg = "#2e2a1a",
    diff_delete_bg = "#2e1a1a",
    diff_text_bg = "#3e3520",
  }

  -- Clear existing highlights
  vim.cmd('highlight clear')
  if vim.fn.exists('syntax_on') then
    vim.cmd('syntax reset')
  end
  vim.o.termguicolors = true
  vim.g.colors_name = 'cursor-dark'

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Editor
  hi('Normal', { fg = colors.fg, bg = colors.bg })
  hi('NormalFloat', { fg = colors.fg, bg = colors.bg_dark })
  hi('FloatBorder', { fg = colors.border, bg = colors.bg_dark })
  hi('Cursor', { fg = colors.bg, bg = colors.fg })
  hi('CursorLine', { bg = colors.bg_highlight })
  hi('CursorLineNr', { fg = colors.fg, bold = true })
  hi('LineNr', { fg = colors.fg_muted })
  hi('SignColumn', { bg = colors.bg })
  hi('ColorColumn', { bg = colors.bg_highlight })
  hi('Visual', { bg = colors.bg_selection })
  hi('VisualNOS', { bg = colors.bg_selection })
  hi('Search', { fg = colors.bg, bg = colors.info })
  hi('IncSearch', { fg = colors.bg, bg = colors.orange })
  hi('MatchParen', { fg = colors.orange, bold = true })
  
  -- Pmenu (completion menu)
  hi('Pmenu', { fg = colors.fg, bg = colors.bg_dark })
  hi('PmenuSel', { fg = colors.fg, bg = colors.bg_selection })
  hi('PmenuSbar', { bg = colors.bg_highlight })
  hi('PmenuThumb', { bg = colors.fg_muted })

  -- Statusline
  hi('StatusLine', { fg = colors.fg_muted, bg = colors.bg_dark })
  hi('StatusLineNC', { fg = colors.fg_muted, bg = colors.bg_dark })
  hi('WinSeparator', { fg = colors.border })

  -- Tabline
  hi('TabLine', { fg = colors.fg_muted, bg = colors.bg_dark })
  hi('TabLineFill', { bg = colors.bg_dark })
  hi('TabLineSel', { fg = colors.fg, bg = colors.bg })

  -- Syntax highlighting
  hi('Comment', { fg = colors.fg_muted, italic = true })
  hi('Constant', { fg = colors.cyan })
  hi('String', { fg = colors.pink })
  hi('Character', { fg = colors.pink })
  hi('Number', { fg = colors.gold })
  hi('Boolean', { fg = colors.cyan })
  hi('Float', { fg = colors.gold })

  hi('Identifier', { fg = colors.fg_dark })
  hi('Function', { fg = colors.orange, bold = true })

  hi('Statement', { fg = colors.cyan })
  hi('Conditional', { fg = colors.cyan })
  hi('Repeat', { fg = colors.cyan })
  hi('Label', { fg = colors.cyan })
  hi('Operator', { fg = colors.fg_dark })
  hi('Keyword', { fg = colors.cyan })
  hi('Exception', { fg = colors.cyan })

  hi('PreProc', { fg = colors.green })
  hi('Include', { fg = colors.green })
  hi('Define', { fg = colors.green })
  hi('Macro', { fg = colors.green })
  hi('PreCondit', { fg = colors.green })

  hi('Type', { fg = colors.blue })
  hi('StorageClass', { fg = colors.cyan })
  hi('Structure', { fg = colors.blue })
  hi('Typedef', { fg = colors.blue })

  hi('Special', { fg = colors.purple })
  hi('SpecialChar', { fg = colors.purple })
  hi('Tag', { fg = colors.blue })
  hi('Delimiter', { fg = colors.fg_dark })
  hi('SpecialComment', { fg = colors.fg_muted, italic = true })
  hi('Debug', { fg = colors.orange })

  hi('Underlined', { underline = true })
  hi('Ignore', { fg = colors.fg_muted })
  hi('Error', { fg = colors.error })
  hi('Todo', { fg = colors.yellow, bold = true })

  -- Treesitter
  hi('@variable', { fg = colors.fg_dark })
  hi('@variable.builtin', { fg = colors.fg_dark })
  hi('@variable.parameter', { fg = colors.yellow })
  hi('@variable.member', { fg = colors.purple })
  hi('@constant', { fg = colors.cyan })
  hi('@constant.builtin', { fg = colors.cyan })
  hi('@module', { fg = colors.orange })
  hi('@label', { fg = colors.cyan })
  hi('@string', { fg = colors.pink })
  hi('@string.escape', { fg = colors.fg_dark })
  hi('@string.regexp', { fg = colors.fg_dark })
  hi('@character', { fg = colors.pink })
  hi('@number', { fg = colors.gold })
  hi('@boolean', { fg = colors.cyan })
  hi('@float', { fg = colors.gold })
  hi('@function', { fg = colors.orange, bold = true })
  hi('@function.builtin', { fg = colors.cyan })
  hi('@function.call', { fg = colors.purple })
  hi('@function.method', { fg = colors.orange })
  hi('@function.method.call', { fg = colors.purple })
  hi('@constructor', { fg = colors.blue })
  hi('@operator', { fg = colors.fg_dark })
  hi('@keyword', { fg = colors.cyan })
  hi('@keyword.function', { fg = colors.cyan })
  hi('@keyword.operator', { fg = colors.cyan })
  hi('@keyword.import', { fg = colors.purple })
  hi('@keyword.return', { fg = colors.cyan })
  hi('@punctuation', { fg = colors.fg_dark })
  hi('@punctuation.bracket', { fg = colors.fg_dark })
  hi('@punctuation.delimiter', { fg = colors.fg_dark })
  hi('@comment', { fg = colors.fg_muted, italic = true })
  hi('@type', { fg = colors.blue })
  hi('@type.builtin', { fg = colors.cyan })
  hi('@type.definition', { fg = colors.orange })
  hi('@attribute', { fg = colors.green })
  hi('@property', { fg = colors.purple })
  hi('@tag', { fg = colors.blue })
  hi('@tag.attribute', { fg = colors.purple })
  hi('@tag.delimiter', { fg = colors.fg_muted })

  -- LSP
  hi('DiagnosticError', { fg = colors.error })
  hi('DiagnosticWarn', { fg = colors.warning })
  hi('DiagnosticInfo', { fg = colors.info })
  hi('DiagnosticHint', { fg = colors.hint })
  hi('DiagnosticUnderlineError', { undercurl = true, sp = colors.error })
  hi('DiagnosticUnderlineWarn', { undercurl = true, sp = colors.warning })
  hi('DiagnosticUnderlineInfo', { undercurl = true, sp = colors.info })
  hi('DiagnosticUnderlineHint', { undercurl = true, sp = colors.hint })
  hi('LspReferenceText', { bg = colors.bg_highlight })
  hi('LspReferenceRead', { bg = colors.bg_highlight })
  hi('LspReferenceWrite', { bg = colors.bg_highlight })

  -- Git signs
  hi('GitSignsAdd', { fg = colors.git_add })
  hi('GitSignsChange', { fg = colors.git_change })
  hi('GitSignsDelete', { fg = colors.git_delete })
  hi('DiffAdd', { bg = colors.diff_add_bg })
  hi('DiffChange', { bg = colors.diff_change_bg })
  hi('DiffDelete', { bg = colors.diff_delete_bg })
  hi('DiffText', { bg = colors.diff_text_bg })

  -- Telescope
  hi('TelescopeNormal', { fg = colors.fg, bg = colors.bg_dark })
  hi('TelescopeBorder', { fg = colors.border, bg = colors.bg_dark })
  hi('TelescopePromptNormal', { fg = colors.fg, bg = colors.bg_highlight })
  hi('TelescopePromptBorder', { fg = colors.bg_highlight, bg = colors.bg_highlight })
  hi('TelescopePromptTitle', { fg = colors.bg, bg = colors.orange })
  hi('TelescopeResultsTitle', { fg = colors.bg_dark, bg = colors.bg_dark })
  hi('TelescopePreviewTitle', { fg = colors.bg, bg = colors.green_bright })
  hi('TelescopeSelection', { bg = colors.bg_selection })
  hi('TelescopeMatching', { fg = colors.info, bold = true })

  -- nvim-cmp
  hi('CmpItemAbbrMatch', { fg = colors.info, bold = true })
  hi('CmpItemAbbrMatchFuzzy', { fg = colors.info, bold = true })
  hi('CmpItemKindFunction', { fg = colors.orange })
  hi('CmpItemKindMethod', { fg = colors.orange })
  hi('CmpItemKindVariable', { fg = colors.fg_dark })
  hi('CmpItemKindConstant', { fg = colors.cyan })
  hi('CmpItemKindClass', { fg = colors.blue })
  hi('CmpItemKindInterface', { fg = colors.blue })
  hi('CmpItemKindModule', { fg = colors.orange })
  hi('CmpItemKindProperty', { fg = colors.purple })
  hi('CmpItemKindKeyword', { fg = colors.cyan })
  hi('CmpItemKindText', { fg = colors.fg_dark })
  hi('CmpItemKindSnippet', { fg = colors.pink })
  hi('CmpItemKindFile', { fg = colors.fg_dark })
  hi('CmpItemKindFolder', { fg = colors.yellow })

  -- WhichKey
  hi('WhichKey', { fg = colors.cyan })
  hi('WhichKeyGroup', { fg = colors.orange })
  hi('WhichKeyDesc', { fg = colors.fg_dark })
  hi('WhichKeySeparator', { fg = colors.fg_muted })
  hi('WhichKeyFloat', { bg = colors.bg_dark })

  -- Indent guides
  hi('IndentBlanklineChar', { fg = colors.border })
  hi('IndentBlanklineContextChar', { fg = colors.fg_muted })
  hi('IblIndent', { fg = colors.border })
  hi('IblScope', { fg = colors.fg_muted })

  -- Misc
  hi('Directory', { fg = colors.blue })
  hi('Title', { fg = colors.orange, bold = true })
  hi('Question', { fg = colors.cyan })
  hi('MoreMsg', { fg = colors.cyan })
  hi('WarningMsg', { fg = colors.warning })
  hi('ErrorMsg', { fg = colors.error })
  hi('NonText', { fg = colors.fg_muted })
  hi('SpecialKey', { fg = colors.fg_muted })
  hi('Folded', { fg = colors.fg_muted, bg = colors.bg_highlight })
  hi('FoldColumn', { fg = colors.fg_muted, bg = colors.bg })
end

return M

