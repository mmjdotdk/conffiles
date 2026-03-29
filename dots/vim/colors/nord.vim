vim9script
# Nord Colorscheme for Vim 9+
# Author: ChatGPT
# Version: 1.2

set background=dark
hi clear
if exists("syntax_on")
  syntax reset
endif
g:colors_name = "nord"

# ------------------------------------------------------------
# Nord Palette
# ------------------------------------------------------------
const nord0  = "#2E3440"
const nord1  = "#3B4252"
const nord2  = "#434C5E"
const nord3  = "#4C566A"
const nord4  = "#D8DEE9"
const nord5  = "#E5E9F0"
const nord6  = "#ECEFF4"
const nord7  = "#8FBCBB"
const nord8  = "#88C0D0"
const nord9  = "#81A1C1"
const nord10 = "#5E81AC"
const nord11 = "#BF616A"
const nord12 = "#D08770"
const nord13 = "#EBCB8B"
const nord14 = "#A3BE8C"
const nord15 = "#B48EAD"

# ------------------------------------------------------------
# Helper
# ------------------------------------------------------------
def Hi(group: string, fg: string = '', bg: string = '', style: string = '')
  var cmd = 'hi ' .. group
  if fg != ''
    cmd ..= ' guifg=' .. fg
  endif
  if bg != ''
    cmd ..= ' guibg=' .. bg
  endif
  if style != ''
    cmd ..= ' gui=' .. style
  endif
  execute cmd
enddef

# ------------------------------------------------------------
# UI Elements
# ------------------------------------------------------------
Hi('Normal',        nord4, nord0)
Hi('CursorLine',    '',    nord1)
Hi('CursorColumn',  '',    nord1)
Hi('ColorColumn',   '',    nord1)
Hi('LineNr',        nord3)
Hi('CursorLineNr',  nord13, '', 'bold')
Hi('StatusLine',    nord6, nord2)
Hi('StatusLineNC',  nord4, nord1)
Hi('VertSplit',     nord2, nord0)
Hi('Pmenu',         nord4, nord2)
Hi('PmenuSel',      nord0, nord8)
Hi('PmenuSbar',     '',    nord2)
Hi('PmenuThumb',    '',    nord4)
Hi('Visual',        '',    nord2)
Hi('Search',        nord0, nord13)
Hi('IncSearch',     nord0, nord12)
Hi('MatchParen',    nord13, '', 'bold')
Hi('Folded',        nord3, nord1)
Hi('Title',         nord8, '', 'bold')

# ------------------------------------------------------------
# Syntax
# ------------------------------------------------------------
Hi('Comment',        nord3)
Hi('Constant',       nord9)
Hi('String',         nord14)
Hi('Character',      nord14)
Hi('Number',         nord15)
Hi('Boolean',        nord9)
Hi('Float',          nord15)

Hi('Identifier',     nord8)
Hi('Function',       nord8)

Hi('Statement',      nord9, '', 'bold')
Hi('Conditional',    nord9, '', 'bold')
Hi('Repeat',         nord9, '', 'bold')
Hi('Operator',       nord9)
Hi('Keyword',        nord9, '', 'bold')
Hi('Exception',      nord11, '', 'bold')

Hi('Type',           nord7, '', 'bold')
Hi('StorageClass',   nord7)
Hi('Structure',      nord7)
Hi('Typedef',        nord7)

Hi('Special',        nord12)
Hi('SpecialChar',    nord13)
Hi('Delimiter',      nord6)
Hi('SpecialComment', nord3, '', 'italic')
Hi('Debug',          nord11)

Hi('Underlined',     nord8, '', 'underline')
Hi('Ignore',         nord3)
Hi('Error',          nord0, nord11)
Hi('Todo',           nord13, '', 'bold')

# ------------------------------------------------------------
# Diagnostics (LSP)
# ------------------------------------------------------------
Hi('DiagnosticError', nord11)
Hi('DiagnosticWarn',  nord13)
Hi('DiagnosticInfo',  nord8)
Hi('DiagnosticHint',  nord14)

# ------------------------------------------------------------
# Diff
# ------------------------------------------------------------
Hi('DiffAdd',    nord14, '#335533')
Hi('DiffChange', nord8,  '#334455')
Hi('DiffDelete', nord11, '#553333')
Hi('DiffText',   nord6,  '#336699')

# ------------------------------------------------------------
# Markdown
# ------------------------------------------------------------
Hi('markdownHeadingDelimiter', nord9, '', 'bold')
Hi('markdownCode',             nord14)
Hi('markdownCodeBlock',        nord14)
Hi('markdownLinkText',         nord8, '', 'underline')

