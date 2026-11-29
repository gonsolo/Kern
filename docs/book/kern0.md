# Kern0: the bootstrap subset

Kern0 is the part of Kern that the compiler needs to compile itself. Every Kern0 program is a
Kern program.

## Bootstrap

The first compiler, stage 0, was written in Rust and compiled Kern0. Stage 1 is the same compiler
written in Kern0, in `compiler/`. Once stage 1 compiled itself to a fixed point (two successive
builds generate identical LLVM IR), stage 0 was deleted; it remains in the git history.

The compiler is now built from a seed: `bootstrap/kern.ll` is the compiler's own LLVM IR.
`./bootstrap.sh` compiles the seed with clang, rebuilds the compiler from its sources, rebuilds it
once more with the result, and checks the fixed point. `./bootstrap.sh --update-seed` replaces the
seed after a change to the compiler. `tests/run.sh` runs the bootstrap and the tests.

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

`decreasing measure` at the top of a `while` body, next to its invariants, names an `Int` that
each step lowers. As in Dafny it is checked only where the loop goes on: before each step it
must be at least 0, and after it lower than before, or the loop aborts
(`tests/kern0/measure.kern`, `measure_abort.kern`). So a loop that proofs show never aborts also
ends, and a loop that does not run never aborts.

A recursive function opens with `decreasing measure` over its parameters. At every recursive call
it is evaluated on the arguments and must be at least 0 and below the caller's, or the call
aborts (`tests/kern0/recursion.kern`, `recursion_abort.kern`). A call from outside is not
checked.

## Expressions

Precedence from low to high: `or`, `and`, `not`, comparisons, `until` and `through`, `+ -`,
`* / %`, unary `-`, then calls `f(a, label: b)`, fields `a.b`, indexing `a[i]`, and literals.

## Types

`Int` (64-bit), `Float` (64-bit), `Bool`, `String` (immutable bytes), `List[T]`,
`Map[T]` (string keys), `Optional[T]`, user structs and enums. No user generics.

## Implementation

- Every value occupies 8 bytes: `Int`, `Float` and `Bool` directly, everything else as a pointer.
  Generic containers are therefore uniform.
- Structs, enums, lists and maps live on the heap and are never freed. Programs that respect
  Kern's move rules cannot tell the difference from value semantics.
- A small C runtime, `runtime/runtime.c`, provides strings, lists, maps, files and process
  control. It is temporary: it will be replaced by Kern library code over raw memory primitives.

## Proofs

`kern prove FILE` translates every `theorem` in FILE, and the functions it uses, to Lean 4 and has
Lean's kernel check them, through the Lake project in `proofs/` (which shares the compiled Mathlib
of the mis-lean project).

### One meaning

The meaning of a Kern program is defined once, by the evaluator in
`proofs/KernProofs/Semantics.lean`: programs as data, evaluated with fuel. For every translated
function, `kern prove` also emits it as data and a theorem that the evaluator computes exactly the
convenient form that the proofs use. So a theorem about the convenient form is a theorem about the
program's defined meaning.

- `Int` is 64-bit two's complement (`BitVec 64`), exactly as compiled: `absolute(x) >= 0` is false
  for x = -2^63, and Lean refutes it. Integer theorems are decided by bit-blasting (`bv_decide`).
- `Float` is a parameter of the evaluator (`FloatOps`): any type with arithmetic, comparisons,
  equality, literals and a square root. ℝ is an instance, and so is Lean's own IEEE `Float`.
  Translated definitions, structs, agreement and safety theorems are generic in it, so a function
  proved never to abort never aborts with machine floats, whatever their rounding: each safety
  theorem is also instantiated at `Float`. Theorems about values (`x * x >= 0`) are about ℝ; that
  machine floats approximate them is proved separately, as rounding-error bounds (below).
- The evaluator is in Lean because theorems need Lean's kernel and Mathlib. It can later be mirrored
  as a Kern reference interpreter, and a proof kernel written in Kern could check Lean's exported
  terms, so that the trust moves to Kern.

### Equation chains and randomness

- `proof:` takes an equation chain, `first = second = third since fact`, continued on indented
  lines. Each `since` fact is proved first; each step is proved by automation.
- A function with a `Random` parameter becomes a program in the free monad of the mis-lean project
  (`proofs/KernProofs/Prog.lean`): each `random.uniform()` binds a uniform number in [0, 1].
  `expected(f(…)) = y` states that its expectation, a Lebesgue integral, equals y.
  `library/sampling.kern` proves Russian roulette unbiased this way. In the evaluator, a program's
  meaning is itself such a random program (pure code gives `Prog.pure`), and a draw reaches the
  program as `FloatOps.ofReal u`: the identity for ℝ, rounding for machine floats.
- Structs become Lean structures and methods functions named `Type.method` whose first parameter
  is `self`; in the evaluator a struct is a list of field values (`toValue`).
  `tests/kern0/vector_proofs.kern` proves facts about the renderer's own `Vector`, such as that a
  cross product is perpendicular to its inputs.
- Mutable variables and `for` loops over lists and `until` ranges. In the evaluator a loop names
  the variables it updates and runs its body once per element; in proofs it is a `List.foldl`
  over a tuple of those variables. The general lemma `loopMeaning_agrees` relates the two, so each
  agreement proof is one rewrite per loop. Automation proves facts about a fold with
  `foldl_invariant`: true at the start and kept by every step (`tests/kern0/loop_proofs.kern`).
- `invariant condition` as the first line of a loop body is ghost code: erased when compiling,
  and in proofs the loop becomes a function of its own with a lemma that the condition survives
  it, proved from one step. Theorems use the lemma wherever the loop appears; a condition the
  loop does not keep is rejected (`tests/kern0/false_invariant.kern`).
- Loops nest. The agreement proof follows the loops' structure: rewrite a loop, then prove its
  step with the inner loops rewritten inside it, with the outer names in scope as `let`s.
- Failure is part of the meaning. What the compiled code aborts on fails in the evaluator:
  integer division by zero or the one overflowing quotient (the compiler emits the check;
  before, it emitted a bare `sdiv`, undefined behaviour), and an index out of range. Agreement is
  therefore `Agrees`: the program fails, or it computes exactly the function the proofs use, which
  reads `getD … default` for an index. Theorems hold for every run that does not abort. That a
  program never aborts is a separate safety property, to be proved where it matters.
- `and` and `or` evaluate their right side only when needed, as the compiled code does, so
  `j < text.length and text.byte(j) == 32` never aborts. A `while` test and measure may assume
  the loop's invariants.
- `never_fails(f(x))` claims that a call never aborts: the evaluator computes exactly `f`'s value.
  Loops are proved with the stronger fold lemma, whose steps know the element comes from the
  list, so `values[i]` for `i in 0 until values.length` is in range. Machine lists are shorter
  than 2^63, which every list variable assumes; preconditions go in `with`
  (`tests/kern0/partial_proofs.kern`). Unsafe calls are rejected (`false_safety_*.kern`).
- No step budget: a function can only call functions defined before it, so failure means a real
  abort, never an exhausted budget (which would make `Agrees` hold for nothing). The evaluator
  takes calls as a parameter and recurses structurally on syntax, and calls recurse on a depth
  that never runs out in an ordered program. Structural recursion matters: with well-founded
  recursion, Lean's kernel needed minutes to check one renderer function, now it takes seconds.
  Variables are numbered and functions are called by position, and operators are a small type,
  so the kernel compares numbers rather than names.
- Theorems quantify over the components of struct parameters (`self_origin_x : ℝ`, …), so a
  caller's call matches the callee's theorem first-order; loops get the struct back as a `let`.
  Each proof unfolds only its own function, callees stay folded behind their theorems.
- Proofs compose over calls. A function's theorems hold at every position after it in the
  program; a caller's proof keeps the call folded and applies the callee's theorem: its agreement
  for `Agrees`, its `never_fails` theorem for safety, with the callee's conditions discharged from
  the caller's (`tests/kern0/call_proofs.kern`, `false_safety_call.kern`).
- The renderer's own intersection code is proved never to abort (`renderer/scene_proofs.kern`):
  `intersect_quad` through the vector methods, and `Scene.intersect`, the closest-hit loop that
  indexes `self.surfaces[i]`, for every scene, and `Scene.occluded`, the shadow test that returns
  from inside its loop. These proofs hold for every Float type, so for the machine's doubles.
- A `return` inside a loop ends it early. The evaluator's loop state is `Except`: a returned
  value, or the variables to go on with. In proofs such a loop is `foldReturn`, a fold whose
  step returns `Except.error value` or `Except.ok state`, followed by a `match` on how it ended;
  `loopMeaning_return_agrees` and `loopMeaning_return_computes` relate the two
  (`tests/kern0/return_proofs.kern`, `false_safety_return.kern`). Such a loop may not be nested
  yet.
- A `break` ends the innermost loop with its current state. In proofs that loop is `foldBreak`,
  whose step returns `Except.error state` to stop, so it is a value like `List.foldl` and nests
  like any loop (`tests/kern0/break_proofs.kern`, `false_safety_break.kern`). In the evaluator a
  step ends the loop with `error`: a returned value or, after `break`, the state.
- A `continue` ends one step with the state as it is: in proofs the step's value at that point is
  the state tuple (`false_safety_continue.kern`).
- Rounding errors. `rounding_error(f(x)) <= bound` claims that for every rounding with relative
  error at most 2^-53 (`RoundingModel`, which IEEE doubles satisfy while nothing overflows or
  underflows), the machine's result is within `bound` of the exact one; `unit_roundoff` is 2^-53
  and `abs` is |x| in such claims. The proof runs the generic definition on `Tracked` floats,
  which carry the exact value, the machine value, a bound on the exact magnitude and a bound on
  the difference. Each operation keeps the bounds valid (`valid_add`, `valid_mul`, …), so a run is
  valid by applying those lemmas through the expression; its machine and exact parts are the
  machine and real runs; and its error, a polynomial in the inputs' magnitudes, is compared with
  the claimed bound by `ring_nf; positivity`. The renderer's `Vector.dot` is within
  3.0001 · 2^-53 · Σ|aᵢ||bᵢ| (`tests/kern0/rounding_proofs.kern`); a bound tighter than the
  analysis is rejected (`false_rounding.kern`).
- Division and square roots need their divisor or argument to stay positive on both runs, so a
  tracked float also carries a lower bound on its exact value, which is the exact value itself
  for inputs and their sums and products (`known`). A run is bounded only where that lower bound
  exceeds the error; the theorem's `with` condition supplies it (`v.length() > 0.0`), and
  denominators are cleared by `field_simp`. `Vector.length` is within 4.0001 · 2^-53 of the
  exact length. The square root's bound is the argument's relative error times √size, which
  loses the halving a square root gives, so the tight constant would be about 2.5. Not yet:
  negative divisors.
- Branches. A tracked run follows the machine's comparisons, so its exact part is the real run
  only where both decide alike. That is automatic for comparisons of inputs with each other and
  with 0 (rounding keeps 0): `absolute` and `clamp` are exact, and each path of a branching
  function gets its own bound. A branch on a computed value can go the other way on the machine,
  and such a claim is rejected (`false_rounding_branch.kern`); bounding it needs a margin.
- A `while` loop needs a `decreasing` measure. The evaluator runs at most the measure on entry
  plus two tests and fails, as the compiled code aborts, when a step starts with the measure
  below 0 or does not lower it; so failure never means an exhausted budget. In proofs it is
  `whileLoop`, which steps while the test holds, bounded the same way, and `whileRun_agrees`
  relates the two. `never_fails` also proves, with `bv_decide`, that the measure is at least 0
  whenever the test holds and that every step lowers it; steps may assume the loop's
  invariants, which are proved to survive each step
  (`tests/kern0/while_proofs.kern`, `false_while.kern`). A `break` makes it `whileBreak`, whose
  step returns `Except.error state` to stop. Not yet: `return` in a `while`, and invariants
  about its result.
- A recursive function needs a `decreasing` measure. The evaluator runs it with fuel: the
  measure on entry plus one calls deep, each recursive call failing, as the compiled code
  aborts, unless its measure is at least 0 and below the caller's. In proofs it is `f_fuel`, a
  structurally recursive Lean function with the same checks, and `f` gives it the same fuel.
  `runRecursive_agrees` does the induction on fuel, so the generated proof shows one step, with
  the recursive calls agreeing by induction like calls of other functions
  (`tests/kern0/recursion_proofs.kern`, `false_recursion.kern`).
- `never_fails` for a recursive function takes the theorem's condition as an invariant: by
  `runRecursive_computes`, the step may rewrite a recursive call by induction once its arguments
  keep the condition and lower the measure, which `bv_decide` shows from the path to the call.
  `factorial` never aborts and `gcd` never aborts for nonnegative inputs; for a < 0 a recursive
  call's measure is below 0 and the claim is rejected (`false_safety_recursion.kern`). SAT solvers
  struggle with 64-bit remainders, so `kern_facts` states `0 ≤ a % b < b` for nonnegative
  operands from a lemma proved once. Not yet: struct parameters, mutual recursion.
- A `String` is its bytes: in proofs a list of Int, so `s.length` is a list's length and
  `s.byte(i)` is indexing, which aborts out of range as the runtime does. Theorems about all
  such lists hold for all strings (`tests/kern0/string_proofs.kern`, `false_safety_string.kern`).
  Not yet: string literals, `slice`, comparison.
- The compiler's own lexer scans with pure functions, `word_end`, `run_end` and `line_end`,
  each a `while` loop with an invariant and a measure; `compiler/lexer_proofs.kern` proves that
  they never abort for any source and any start at least 0.
- Not yet: effects as types.
