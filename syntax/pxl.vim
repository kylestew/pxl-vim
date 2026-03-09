if exists('b:current_syntax')
  finish
endif

" Comments
syn match pxlComment '#.*$' contains=@Spell

" Number literals
syn match pxlNumber '\<0x[0-9a-fA-F]\+\>'
syn match pxlNumber '\<0[0-7]\+\>'
syn match pxlNumber '\<-\?\d\+\>'

" Directives
syn match pxlDirective '@advanced\>'
syn match pxlDirective '@gray\>'
syn match pxlDirective '@binary\>'

" Palette block
syn region pxlPaletteBlock start='@palette\s*{' end='}' contains=pxlPaletteColor,pxlComment
syn match pxlPaletteColor '\<[0-9a-fA-F]\{6}\>' contained

" Macro definitions
syn match pxlMacroDef '%[a-zA-Z0-9_-]\+'

" Macro body braces
syn match pxlMacroBrace '[{}]'

" Variables (single-letter built-ins, standalone)
syn match pxlVariable '\<[xywh]\>'
syn match pxlVariable '\<[fsp]\>'

" Stack operations
syn keyword pxlStackOp dup swap drop over

" Operators
syn keyword pxlOperator min max abs neg
syn match pxlOperator '=='
syn match pxlOperator '!='
syn match pxlOperator '>='
syn match pxlOperator '<='

" Advanced operators
syn keyword pxlAdvanced clamp hypot wrap sin cos atan2 sqrt sq not

" Control flow (case-insensitive)
syn match pxlControl '\c\<IF\>'
syn match pxlControl '\c\<ELSE\>'
syn match pxlControl '\c\<ENDIF\>'

" Highlight links
hi def link pxlComment Comment
hi def link pxlNumber Number
hi def link pxlDirective PreProc
hi def link pxlPaletteColor Constant
hi def link pxlVariable Identifier
hi def link pxlStackOp Function
hi def link pxlOperator Operator
hi def link pxlAdvanced Special
hi def link pxlControl Conditional
hi def link pxlMacroDef Define
hi def link pxlMacroBrace Delimiter

let b:current_syntax = 'pxl'
