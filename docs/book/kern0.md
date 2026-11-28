# Kern0: the bootstrap subset

Kern0 is the part of Kern that the bootstrap compiler needs to compile itself. Stage 0 is
written in Rust and compiles Kern0; stage 1 is the same compiler written in Kern0. Once stage 1
compiles itself, stage 0 is deleted. Every Kern0 program is a Kern program.

## Lexical structure

- Comments start with `#`. Indentation is spaces only.
- A line that ends with `:` and is followed by a more indented line opens a block.
- A more indented line that does not follow a `:` continues the previous line. This covers lines
  starting with `.`, lines starting with `otherwise`, and lines after a trailing `do`.
- Inside `(` and `[`, line breaks and indentation are ignored.
- Literals: integers (`42`, `0x2A`, `0b101`, `1_000`), floats (`1.5`, `2e-3`), strings
  (`"text"` with `\n`, `\t`, `\\`, `\"`, `\0`), `true`, `false`.

## Declarations

```kern
from compiler.lexer import Token, tokenize
import compiler.ast

limit = 100                                  # module constant

struct Lexer:
    source: String
    mutable position: Int = 0

    function peek(self) -> Int:
        return self.source.byte(self.position)

enum Token:
    case identifier(name: String)
    case integer(value: Int)
    case end

function main(arguments: List[String]) -> Int:
    return 0

external function write(descriptor: Int, text: String) -> Int
```

## Statements

`name = value`, `mutable name = value`, `name: Type = value`, `target = value`, `+=`, `-=`,
`*=`, `/=`, `return`, `if … else if … else`, `while`, `for name in list`, `for i in 0 until n`,
`match` with `case`, `break`, `continue`, `pass`, and a binding or expression followed by
`otherwise` and a statement, for `Optional` values.

## Expressions

Precedence from low to high: `or`, `and`, `not`, comparisons, `until` and `through`, `+ -`,
`* / %`, unary `-`, then calls `f(a, label: b)`, fields `a.b`, indexing `a[i]`, and literals.

## Types

`Int` (64-bit), `Float` (64-bit), `Bool`, `String` (immutable bytes), `List[T]`,
`Map[T]` (string keys), `Optional[T]`, user structs and enums. No user generics.

## Implementation in stage 0

- Every value occupies 8 bytes: `Int`, `Float` and `Bool` directly, everything else as a pointer.
  Generic containers are therefore uniform.
- Structs, enums, lists and maps live on the heap and are never freed. Programs that respect
  Kern's move rules cannot tell the difference from value semantics.
- A small C runtime provides strings, lists, maps, files and process control. Stage 1 replaces
  it with Kern code over raw memory primitives.

## Proofs in stage 0

`kern0 prove FILE` translates every `theorem` in FILE, and the pure functions it uses, to Lean 4,
and Lean's kernel checks them. `proof by automation` becomes a fixed tactic: unfold the
definitions, normalise, split every `if`, then `omega`.

- Supported: functions over `Int` and `Bool` built from bindings, `if` and `return`; theorems
  with `for all`, an optional `with` assumption, and `=` or a Boolean claim.
- `Int` is read as the mathematical integers. That machine integers do not overflow is an
  assumption, listed in the trusted base like the float model.
- Division and remainder map to `Int.tdiv` and `Int.tmod`, which round toward zero like the
  generated code.
- Not yet: recursion (needs `decreasing`), equation chains, other types.
