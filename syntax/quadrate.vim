if exists("b:current_syntax")
    finish
endif

syntax keyword axiomKeyword use fn const __c
syntax keyword axiomType abs acos add asin atan avg break cb cbrt call ceil clear cos dec defer depth div dup dup2 else elseif end eq error eval floor for ge gt if inc inv je jez jg jge jgez jl jlz jle jlez jmp jne jnz jz le ln local log10 loop lt mark max min mod mul ne neg nip over pick pop pow print push read reduce return revert roll rot rot2 round scale sin sq sqrt sub sum swap swap2 tan test tuck within write
syntax match axiomComment /\/\/.*/
syntax match axiomFunction /\<fn\s\+\zs\w\+\>/
syntax match axiomIdentifier /\w\+\(::\w\+\)*\>/
syntax match axiomLabel /^\w\+\:/
syntax match axiomNumber /\<\d\+\>/
syntax match axiomString /".*"/
syntax match axiomUseName /\<use\s\+\zs\w\+\>/
syntax region axiomBlockComment start=/\/\*/ end=/\*\//

highlight link axiomBlockComment Comment
highlight link axiomComment Comment
highlight link axiomFunction Function
highlight link axiomIdentifier Identifier
highlight link axiomKeyword Keyword
highlight link axiomLabel Label
highlight link axiomNumber Number
highlight link axiomString String
highlight link axiomType Type
highlight link axiomUseName Identifier

let b:current_syntax = "quadrate"

