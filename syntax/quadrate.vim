if exists("b:current_syntax")
    finish
endif

syntax keyword axiomKeyword use fn const
syntax keyword axiomType abs acos add asin atan avg cb cbrt ceil clear cos dec defer depth div dup error eval floor inc inv je jg jge jl jle jmp jne jnz jz ln log10 mark max min mod mul neg nip over pick pop pow print push read reduce return revert roll rot rot2 round scale sin sq sqrt sub sum swap tan tuck write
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

