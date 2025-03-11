if exists("b:current_syntax")
    finish
endif

syntax keyword axiomKeyword use fn const
syntax keyword axiomType abs add chs clear dec div dup inc inv je jg jge jl jle jmp jne jnz jz mul over pop print push read return rot set_a set_b set_c set_d sub swap write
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

