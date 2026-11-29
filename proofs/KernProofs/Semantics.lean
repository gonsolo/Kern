-- The meaning of Kern's core: programs as data, and an evaluator that defines what they compute.
-- Int is 64-bit two's complement, as the compiled code behaves; what the compiled code aborts on
-- (division by zero, an index out of range) fails. Float is a parameter: any type with
-- the operations below, so that proofs can use ℝ while the machine uses IEEE floats. A program's
-- meaning is a random program (Prog): pure code gives Prog.pure, and random.uniform() draws a real
-- number in [0, 1], which reaches the program as FloatOps.ofReal.
import KernProofs.Prog

namespace Kern

open KernProofs

/-- What a Float must provide: arithmetic, comparisons and equality with Lean's usual notation,
literals, square root, and how a uniform draw becomes a Float. ℝ is an instance; the machine's
IEEE doubles are another. Definitions and safety theorems are generic in it, so a program proved
never to abort never aborts with the machine's floats either. -/
class FloatOps (F : Type) extends Add F, Sub F, Mul F, Div F, Neg F, LT F, LE F, BEq F, Inhabited F where
  ofLiteral : ℚ → F
  ofReal : ℝ → F
  sqrt : F → F
  decLt : ∀ a b : F, Decidable (a < b)
  decLe : ∀ a b : F, Decidable (a ≤ b)

instance {F : Type} [FloatOps F] (a b : F) : Decidable (a < b) := FloatOps.decLt a b
instance {F : Type} [FloatOps F] (a b : F) : Decidable (a ≤ b) := FloatOps.decLe a b

noncomputable instance : FloatOps ℝ where
  toAdd := inferInstance
  toSub := inferInstance
  toMul := inferInstance
  toDiv := inferInstance
  toNeg := inferInstance
  toLT := inferInstance
  toLE := inferInstance
  toBEq := instBEqOfDecidableEq
  toInhabited := inferInstance
  ofLiteral q := q
  ofReal r := r
  sqrt := Real.sqrt
  decLt := Real.decidableLT
  decLe := Real.decidableLE

/-- Lean's own IEEE 754 doubles, the machine's floats. Literals are rounded through the integer
parts; uniform draws are not modelled here. -/
instance : FloatOps Float where
  ofLiteral q := Float.ofInt q.num / Float.ofNat q.den
  ofReal _ := 0
  sqrt := Float.sqrt
  decLt := Float.decLt
  decLe := Float.decLe

@[simp] theorem ofLiteral_real (q : ℚ) : (FloatOps.ofLiteral q : ℝ) = q := rfl
@[simp] theorem ofReal_real (r : ℝ) : (FloatOps.ofReal r : ℝ) = r := rfl
@[simp] theorem sqrt_real (x : ℝ) : FloatOps.sqrt x = Real.sqrt x := rfl

inductive Value (F : Type) where
  | int : BitVec 64 → Value F
  | float : F → Value F
  | bool : Bool → Value F
  | struct : List (Value F) → Value F
  | list : List (Value F) → Value F

inductive UnaryOp where
  | neg | not | sqrt

inductive BinaryOp where
  | add | sub | mul | div | rem | eq | ne | lt | le | gt | ge | and | or

/-- Variables are numbered within a function and functions by their position in the program: the
kernel compares numbers far faster than names. -/
inductive Expr where
  | int : Int → Expr
  | float : ℚ → Expr
  | bool : Bool → Expr
  | var : Nat → Expr
  | unary : UnaryOp → Expr → Expr
  | binary : BinaryOp → Expr → Expr → Expr
  | call : Nat → List Expr → Expr
  | uniform : Expr
  | construct : List Expr → Expr
  | field : Expr → Nat → Expr
  | listOf : List Expr → Expr
  | length : Expr → Expr
  | index : Expr → Expr → Expr

/-- A loop names the variables it updates (`state`): each iteration starts from their values and
the element, and ends by reading them back. Its meaning is then a fold, like List.foldl. -/
inductive Stmt where
  | bind : Nat → Expr → Stmt
  | ret : Expr → Stmt
  | branch : Expr → List Stmt → List Stmt → Stmt
  | loop : List Nat → Nat → Expr → List Stmt → Stmt
  | loopRange : List Nat → Nat → Expr → Expr → List Stmt → Stmt
  | loopWhile : List Nat → Expr → Expr → List Stmt → Stmt
  | stop : Stmt
  | skip : Stmt

/-- A recursive function names a measure over its parameters (`decreasing`). -/
structure Function where
  name : String
  parameters : List Nat
  body : List Stmt
  measure : Option Expr := none

abbrev Env (F : Type) := Nat → Option (Value F)

def Env.extend {F : Type} (env : Env F) (name : Nat) (v : Value F) : Env F :=
  fun n => if n = name then some v else env n

/-- The meaning of a computation: a random program whose result is `none` when it went wrong. -/
abbrev Meaning (β : Type) := Prog ℝ (Option β)

/-- Sequencing: run `m`, then `k` on its value; a failure stops. -/
def andThen {β γ : Type} : Meaning β → (β → Meaning γ) → Meaning γ
  | .pure none, _ => .pure none
  | .pure (some b), k => k b
  | .uniform f, k => .uniform fun u => andThen (f u) k

@[simp] theorem andThen_pure_some {β γ : Type} (b : β) (k : β → Meaning γ) :
    andThen (.pure (some b)) k = k b := rfl
@[simp] theorem andThen_pure_none {β γ : Type} (k : β → Meaning γ) :
    andThen (.pure none) k = .pure none := rfl
@[simp] theorem andThen_uniform {β γ : Type} (f : ℝ → Meaning β) (k : β → Meaning γ) :
    andThen (.uniform f) k = .uniform fun u => andThen (f u) k := rfl

def give {β : Type} (b : β) : Meaning β := .pure (some b)

/-- The integers a, a + 1, …, b - 1, as a compiled `for i in a until b` visits them. -/
def intRange (a b : BitVec 64) : List (BitVec 64) :=
  (List.range (b.toInt - a.toInt).toNat).map fun k => a + BitVec.ofNat 64 k

/-- How a loop ends: with a returned value (`error`) or its final state (`ok`). -/
abbrev Ended (F : Type) := Except (Value F) (List (Value F))

/-- A loop's state through all elements: a fold whose steps may draw numbers or fail, and end it
early (`error`), by `return` or `break`. -/
def loopMeaning {F : Type} (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F)))) :
    List (Value F) → List (Value F) → Meaning (Ended F)
  | state, [] => give (.ok state)
  | state, x :: xs => andThen (step state x) fun r => match r with
      | .error ended => give ended
      | .ok next => loopMeaning step next xs

/-- A while loop, at most `fuel` tests: a step runs while `test` holds, where the `measure` must be
at least 0, and must lower it, or the loop fails, as the compiled code aborts. -/
def whileMeaning {F : Type} (test : List (Value F) → Meaning Bool) (measure : List (Value F) → Meaning (BitVec 64))
    (step : List (Value F) → Meaning (Except (Ended F) (List (Value F)))) :
    Nat → List (Value F) → BitVec 64 → Meaning (Ended F)
  | 0, _, _ => .pure none
  | fuel + 1, state, m => andThen (test state) fun b =>
      if b then
        if BitVec.sle 0 m = true then andThen (step state) fun r => match r with
          | .error ended => give ended
          | .ok next => andThen (measure next) fun m' =>
              if BitVec.slt m' m = true then whileMeaning test measure step fuel next m' else .pure none
        else .pure none
      else give (.ok state)

/-- A while loop: the measure on entry bounds its steps. -/
def whileRun {F : Type} (test : List (Value F) → Meaning Bool) (measure : List (Value F) → Meaning (BitVec 64))
    (step : List (Value F) → Meaning (Except (Ended F) (List (Value F)))) (state : List (Value F)) : Meaning (Ended F) :=
  andThen (measure state) fun m => whileMeaning test measure step (m.toInt.toNat + 2) state m

def whileFold {σ : Type} (t : σ → Bool) (g : σ → σ) : Nat → σ → σ
  | 0, s => s
  | n + 1, s => if t s then whileFold t g n (g s) else s

/-- A while loop in proofs: steps while `t` holds, at most as many as the measure on entry. -/
def whileLoop {σ : Type} (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → σ) (s : σ) : σ :=
  whileFold t g ((μ s).toInt.toNat + 2) s

/-- A while loop whose step can end it with `break` (`error`). -/
def whileBreakFold {σ : Type} (t : σ → Bool) (g : σ → Except σ σ) : Nat → σ → σ
  | 0, s => s
  | n + 1, s => if t s then (match g s with
      | .error final => final
      | .ok next => whileBreakFold t g n next) else s

def whileBreak {σ : Type} (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → Except σ σ) (s : σ) : σ :=
  whileBreakFold t g ((μ s).toInt.toNat + 2) s

/-- A step that goes on keeps `P`; one that breaks need not. -/
def keeps {σ : Type} (P : σ → Prop) : Except σ σ → Prop
  | .error _ => True
  | .ok next => P next

/-- A step that goes on lowers the measure. -/
def lowers {σ : Type} (μ : σ → BitVec 64) (s : σ) : Except σ σ → Prop
  | .error _ => True
  | .ok next => BitVec.slt (μ next) (μ s) = true

@[simp] theorem keeps_error {σ : Type} (P : σ → Prop) (s : σ) : keeps P (.error s) = True := rfl
@[simp] theorem keeps_ok {σ : Type} (P : σ → Prop) (s : σ) : keeps P (.ok s) = P s := rfl
@[simp] theorem lowers_error {σ : Type} (μ : σ → BitVec 64) (s f : σ) : lowers μ s (.error f) = True := rfl
@[simp] theorem lowers_ok {σ : Type} (μ : σ → BitVec 64) (s n : σ) :
    lowers μ s (.ok n) = (BitVec.slt (μ n) (μ s) = true) := rfl

/-- A fold that a step can end early with a result: a loop with `return` in its body. -/
def foldReturn {σ α β : Type} (g : σ → α → Except β σ) : σ → List α → Except β σ
  | s, [] => .ok s
  | s, x :: xs => match g s x with
      | .error b => .error b
      | .ok next => foldReturn g next xs

/-- A fold's result as the evaluator holds it. -/
def encodeExcept {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) :
    Except β σ → Except (Value F) (List (Value F))
  | .error b => .error (ret b)
  | .ok s => .ok (encode s)

@[simp] theorem encodeExcept_error {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) (b : β) :
    encodeExcept ret encode (.error b) = .error (ret b) := rfl
@[simp] theorem encodeExcept_ok {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) (s : σ) :
    encodeExcept ret encode (.ok s) = .ok (encode s) := rfl

/-- A step's result as the evaluator holds it, for a loop that returns. -/
def encodeReturn {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) :
    Except β σ → Except (Ended F) (List (Value F))
  | .error b => .error (.error (ret b))
  | .ok s => .ok (encode s)

@[simp] theorem encodeReturn_error {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) (b : β) :
    encodeReturn ret encode (.error b) = .error (.error (ret b)) := rfl
@[simp] theorem encodeReturn_ok {F σ β : Type} (ret : β → Value F) (encode : σ → List (Value F)) (s : σ) :
    encodeReturn ret encode (.ok s) = .ok (encode s) := rfl

/-- A fold that a step can end early with its state: a loop with `break` in its body. -/
def foldBreak {σ α : Type} (g : σ → α → Except σ σ) : σ → List α → σ
  | s, [] => s
  | s, x :: xs => match g s x with
      | .error final => final
      | .ok next => foldBreak g next xs

/-- A step's result as the evaluator holds it, for a loop that breaks. -/
def encodeBreak {F σ : Type} (encode : σ → List (Value F)) : Except σ σ → Except (Ended F) (List (Value F))
  | .error s => .error (.ok (encode s))
  | .ok s => .ok (encode s)

@[simp] theorem encodeBreak_error {F σ : Type} (encode : σ → List (Value F)) (s : σ) :
    encodeBreak encode (.error s) = .error (.ok (encode s)) := rfl
@[simp] theorem encodeBreak_ok {F σ : Type} (encode : σ → List (Value F)) (s : σ) :
    encodeBreak encode (.ok s) = .ok (encode s) := rfl

/-- An invariant that holds initially and is kept by every step holds after a fold. -/
theorem foldl_invariant {σ α : Type} {P : σ → Prop} {g : σ → α → σ} {s : σ} {xs : List α}
    (h0 : P s) (hstep : ∀ s x, P s → P (g s x)) : P (xs.foldl g s) := by
  induction xs generalizing s with
  | nil => exact h0
  | cons x xs ih => exact ih (hstep s x h0)

/-- A loop whose steps compute `g` on the elements it visits computes `List.foldl g`. -/
theorem loopMeaning_computes {F σ α : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (element : α → Value F) (g : σ → α → σ) (xs : List α)
    (h : ∀ s x, x ∈ xs → step (encode s) (element x) = give (.ok (encode (g s x)))) :
    ∀ (s : σ), loopMeaning step (encode s) (xs.map element) = give (.ok (encode (xs.foldl g s))) := by
  induction xs with
  | nil => intro s; rfl
  | cons x xs ih =>
    intro s
    simp only [List.map_cons, List.foldl_cons, loopMeaning, h s x List.mem_cons_self, give, andThen_pure_some]
    exact ih (fun s y hy => h s y (List.mem_cons_of_mem x hy)) (g s x)

/-- A loop whose steps compute `g`, which may return early, computes `foldReturn g`. -/
theorem loopMeaning_return_computes {F σ α β : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (ret : β → Value F) (element : α → Value F) (g : σ → α → Except β σ)
    (xs : List α) (h : ∀ s x, x ∈ xs → step (encode s) (element x) = give (encodeReturn ret encode (g s x))) :
    ∀ (s : σ), loopMeaning step (encode s) (xs.map element) = give (encodeExcept ret encode (foldReturn g s xs)) := by
  induction xs with
  | nil => intro s; rfl
  | cons x xs ih =>
    intro s
    simp only [List.map_cons, loopMeaning, foldReturn, h s x List.mem_cons_self, give, andThen_pure_some]
    cases hg : g s x with
    | error b => rfl
    | ok next => exact ih (fun s y hy => h s y (List.mem_cons_of_mem x hy)) next

/-- A loop whose steps compute `g`, which may break, computes `foldBreak g`. -/
theorem loopMeaning_break_computes {F σ α : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (element : α → Value F) (g : σ → α → Except σ σ)
    (xs : List α) (h : ∀ s x, x ∈ xs → step (encode s) (element x) = give (encodeBreak encode (g s x))) :
    ∀ (s : σ), loopMeaning step (encode s) (xs.map element) = give (.ok (encode (foldBreak g s xs))) := by
  induction xs with
  | nil => intro s; rfl
  | cons x xs ih =>
    intro s
    simp only [List.map_cons, loopMeaning, foldBreak, h s x List.mem_cons_self, give, andThen_pure_some]
    cases hg : g s x with
    | error final => rfl
    | ok next => exact ih (fun s y hy => h s y (List.mem_cons_of_mem x hy)) next

/-- A machine list's length is 0 as an Int only when it is 0. -/
@[simp] theorem ofNat_eq_zero_of_lt {n : Nat} (h : n < 9223372036854775808) : BitVec.ofNat 64 n = 0#64 ↔ n = 0 := by
  constructor
  · intro e
    have := congrArg BitVec.toNat e
    simp [BitVec.toNat_ofNat] at this
    omega
  · rintro rfl; rfl

/-- A machine list's length is a nonnegative Int. -/
theorem sle_ofNat_of_lt {n : Nat} (h : n < 2^63) : BitVec.sle 0 (BitVec.ofNat 64 n) = true := by
  have hm : (BitVec.ofNat 64 n).msb = false := by
    rw [BitVec.msb_eq_toNat]; simp [BitVec.toNat_ofNat]; omega
  generalize BitVec.ofNat 64 n = x at hm ⊢
  bv_decide

/-- An index below a machine list's length and at least 0 is in range. -/
theorem index_in_range {n : Nat} {i : BitVec 64} (hi : BitVec.slt i (BitVec.ofNat 64 n) = true)
    (h0 : (0#64).sle i = true) (hn : n < 9223372036854775808) : i.msb = false ∧ i.toNat < n := by
  have hl := sle_ofNat_of_lt hn
  have hm : i.msb = false := by revert h0; bv_decide
  refine ⟨hm, ?_⟩
  have hlt : i.toNat < (BitVec.ofNat 64 n).toNat := by
    have : (BitVec.ofNat 64 n).msb = false := by revert hl; bv_decide
    have hu : i < BitVec.ofNat 64 n := by revert hi hm this; bv_decide
    exact hu
  simp [BitVec.toNat_ofNat] at hlt
  omega

open Lean Elab Tactic Meta in
/-- States every `n < 2^63` in context as a fact `bv_decide` can use. -/
elab "kern_lengths" : tactic => withMainContext do
  for decl in ← getLCtx do
    unless decl.isImplementationDetail do
      try
        let pf ← mkAppM ``sle_ofNat_of_lt #[decl.toExpr]
        let ty ← inferType pf
        liftMetaTactic fun g => do
          let (_, g') ← (← g.assert `kern_length ty pf).intro1P
          return [g']
      catch _ => pure ()

/-- Remainders of nonnegative Ints are below the divisor; SAT solvers find this hard to see. -/
theorem srem_bounds (a b : BitVec 64) : (0#64).sle a = true → (0#64).sle b = true → b ≠ 0#64 →
    (0#64).sle (a.srem b) = true ∧ (a.srem b).slt b = true := by
  intro h1 h2 h3
  have ha : a.msb = false := by revert h1; bv_decide
  have hb : b.msb = false := by revert h2; bv_decide
  have hr : a.srem b = a % b := by simp [BitVec.srem, ha, hb]
  rw [hr]
  have hpos : 0 < b.toNat := by
    rcases Nat.eq_zero_or_pos b.toNat with h | h
    · exact absurd (BitVec.eq_of_toNat_eq (by simpa using h)) h3
    · exact h
  have hlt : a % b < b := by
    show (a % b).toNat < b.toNat
    rw [BitVec.toNat_umod]; exact Nat.mod_lt _ hpos
  generalize a % b = r at *
  revert hlt hb; bv_decide

open Lean Elab Tactic Meta in
partial def collectSrem (e : Lean.Expr) (acc : Array Lean.Expr) : Array Lean.Expr :=
  let acc := if e.isAppOfArity ``BitVec.srem 3 && !e.hasLooseBVars && !acc.contains e then acc.push e else acc
  match e with
  | .app f a => collectSrem a (collectSrem f acc)
  | .lam _ t b _ => collectSrem b (collectSrem t acc)
  | .forallE _ t b _ => collectSrem b (collectSrem t acc)
  | .letE _ t v b _ => collectSrem b (collectSrem v (collectSrem t acc))
  | .mdata _ b => collectSrem b acc
  | .proj _ _ b => collectSrem b acc
  | _ => acc

open Lean Elab Tactic Meta in
/-- States the bounds of every Int remainder in context as facts `bv_decide` can use. -/
elab "kern_remainders" : tactic => withMainContext do
  let mut terms := collectSrem (← instantiateMVars (← getMainTarget)) #[]
  for decl in ← getLCtx do
    unless decl.isImplementationDetail do
      terms := collectSrem (← instantiateMVars decl.type) terms
  for t in terms do
    try
      let pf ← mkAppM ``srem_bounds #[t.getArg! 1, t.getArg! 2]
      let ty ← inferType pf
      liftMetaTactic fun g => do
        let (_, g') ← (← g.assert `kern_remainder ty pf).intro1P
        return [g']
    catch _ => pure ()

macro "kern_facts" : tactic => `(tactic| (kern_lengths; kern_remainders))

/-- An index from `0 until values.length` is in range, for lists of machine size. -/
theorem mem_intRange_length {n : Nat} (hn : n < 2^63) {i : BitVec 64}
    (h : i ∈ intRange 0 (BitVec.ofNat 64 n)) : i.msb = false ∧ i.toNat < n := by
  simp only [intRange, List.mem_map, List.mem_range] at h
  obtain ⟨k, hk, rfl⟩ := h
  have hto : (BitVec.ofNat 64 n).toInt = n := by
    rw [BitVec.toInt_eq_toNat_cond]; simp only [BitVec.toNat_ofNat]
    rw [Nat.mod_eq_of_lt (by omega)]; split <;> omega
  rw [hto] at hk
  simp at hk
  have hk' : k % 2^64 = k := Nat.mod_eq_of_lt (by omega)
  constructor
  · rw [BitVec.msb_eq_toNat]; simp [BitVec.toNat_ofNat, hk']; omega
  · simp [BitVec.toNat_ofNat, hk']; omega

inductive Outcome (F : Type) where
  | returned : Value F → Outcome F
  | continued : Env F → Outcome F
  | stopped : Env F → Outcome F
  | skipped : Env F → Outcome F

def lookupAll {F : Type} (env : Env F) (names : List Nat) : Option (List (Value F)) :=
  names.mapM env

def extendAll {F : Type} (env : Env F) (names : List Nat) (values : List (Value F)) : Env F :=
  (names.zip values).foldl (fun e (n, v) => Env.extend e n v) env

def fromOption {β : Type} : Option β → Meaning β := .pure

/-- A random program's results as Kern values, for comparing with the evaluator. -/
def Prog.map {β γ : Type} (g : β → γ) : Prog ℝ β → Prog ℝ γ
  | .pure b => .pure (g b)
  | .uniform f => .uniform fun u => Prog.map g (f u)

@[simp] theorem map_pure {β γ : Type} (g : β → γ) (b : β) : Prog.map g (.pure b) = .pure (g b) := rfl
@[simp] theorem map_uniform {β γ : Type} (g : β → γ) (f : ℝ → Prog ℝ β) :
    Prog.map g (.uniform f) = .uniform fun u => Prog.map g (f u) := rfl

/-- What the compiled code checks: the program fails, or it computes exactly `b`. Theorems about
`b` then hold for every run that does not fail. -/
def Agrees {β : Type} (m : Meaning β) (b : β) : Prop := m = .pure none ∨ m = give b

@[simp] theorem agrees_none {β : Type} (b : β) : Agrees (.pure none) b := Or.inl rfl

@[simp] theorem agrees_some {β : Type} (a b : β) : Agrees (.pure (some a)) b ↔ a = b := by
  unfold Agrees give
  constructor
  · rintro (h | h) <;> simp_all
  · intro h; exact Or.inr (by rw [h])

@[simp] theorem agrees_andThen_pure {β γ : Type} (o : Option β) (k : β → Meaning γ) (c : γ) :
    Agrees (andThen (.pure o) k) c ↔ ∀ a, o = some a → Agrees (k a) c := by
  cases o <;> simp

@[simp high] theorem agrees_andThen_map {α β γ : Type} (o : Option α) (f : α → β) (k : β → Meaning γ) (c : γ) :
    Agrees (andThen (.pure (o.map f)) k) c ↔ ∀ a, o = some a → Agrees (k (f a)) c := by
  cases o <;> simp

@[simp high] theorem agrees_andThen_ite {β γ : Type} (p : Prop) [Decidable p] (o : Option β) (k : β → Meaning γ)
    (c : γ) : Agrees (andThen (.pure (if p then none else o)) k) c ↔ (¬p → Agrees (andThen (.pure o) k) c) := by
  by_cases h : p <;> simp [h]

@[simp] theorem andThen_assoc {β γ δ : Type} (m : Meaning β) (k₁ : β → Meaning γ) (k₂ : γ → Meaning δ) :
    andThen (andThen m k₁) k₂ = andThen m (fun b => andThen (k₁ b) k₂) := by
  induction m with
  | pure o => cases o <;> rfl
  | uniform f ih => simp only [andThen_uniform]; congr 1; funext u; exact ih u

theorem andThen_agrees {β γ : Type} {m : Meaning β} {a : β} {k : β → Meaning γ} {c : γ}
    (hm : Agrees m a) (hk : Agrees (k a) c) : Agrees (andThen m k) c := by
  rcases hm with h | h <;> subst h
  · simp
  · simpa [give] using hk

theorem andThen_computes {β γ : Type} {m : Meaning β} {a : β} {k : β → Meaning γ} {c : Meaning γ}
    (hm : m = give a) (hk : k a = c) : andThen m k = c := by
  subst hm; simpa [give] using hk

/-- A loop whose steps fail or compute `g` fails or computes `List.foldl g`. -/
theorem loopMeaning_agrees {F σ α : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (element : α → Value F) (g : σ → α → σ)
    (h : ∀ s x, Agrees (step (encode s) (element x)) (.ok (encode (g s x)))) :
    ∀ (xs : List α) (s : σ), Agrees (loopMeaning step (encode s) (xs.map element)) (.ok (encode (xs.foldl g s)))
  | [], _ => by simp [loopMeaning, give]
  | x :: xs, s => by
      simp only [List.map_cons, List.foldl_cons, loopMeaning]
      exact andThen_agrees (h s x) (loopMeaning_agrees step encode element g h xs (g s x))

/-- A loop whose steps fail or compute `g`, which may return early, fails or computes `foldReturn g`. -/
theorem loopMeaning_return_agrees {F σ α β : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (ret : β → Value F) (element : α → Value F) (g : σ → α → Except β σ)
    (h : ∀ s x, Agrees (step (encode s) (element x)) (encodeReturn ret encode (g s x))) :
    ∀ (xs : List α) (s : σ), Agrees (loopMeaning step (encode s) (xs.map element))
      (encodeExcept ret encode (foldReturn g s xs))
  | [], _ => by simp [loopMeaning, foldReturn, encodeExcept, give]
  | x :: xs, s => by
      simp only [List.map_cons, loopMeaning, foldReturn]
      refine andThen_agrees (h s x) ?_
      cases g s x with
      | error b => simp [give]
      | ok next => exact loopMeaning_return_agrees step encode ret element g h xs next

/-- A loop whose steps fail or compute `g`, which may break, fails or computes `foldBreak g`. -/
theorem loopMeaning_break_agrees {F σ α : Type}
    (step : List (Value F) → Value F → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (element : α → Value F) (g : σ → α → Except σ σ)
    (h : ∀ s x, Agrees (step (encode s) (element x)) (encodeBreak encode (g s x))) :
    ∀ (xs : List α) (s : σ), Agrees (loopMeaning step (encode s) (xs.map element)) (.ok (encode (foldBreak g s xs)))
  | [], _ => by simp [loopMeaning, foldBreak, give]
  | x :: xs, s => by
      simp only [List.map_cons, loopMeaning, foldBreak]
      refine andThen_agrees (h s x) ?_
      cases g s x with
      | error final => simp [give]
      | ok next => exact loopMeaning_break_agrees step encode element g h xs next

theorem whileMeaning_agrees {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → σ)
    (ht : ∀ s, Agrees (test (encode s)) (t s)) (hm : ∀ s, Agrees (measure (encode s)) (μ s))
    (h : ∀ s, t s = true → Agrees (step (encode s)) (.ok (encode (g s)))) :
    ∀ (n : Nat) (s : σ) (m : BitVec 64), Agrees (whileMeaning test measure step n (encode s) m)
      (.ok (encode (whileFold t g n s)))
  | 0, _, _ => by simp [whileMeaning]
  | n + 1, s, m => by
      simp only [whileMeaning, whileFold]
      refine andThen_agrees (ht s) ?_
      cases hts : t s
      · simp [give]
      · simp only [if_true]
        split
        · refine andThen_agrees (h s hts) ?_
          refine andThen_agrees (hm (g s)) ?_
          split
          · exact whileMeaning_agrees test measure step encode t μ g ht hm h n (g s) _
          · simp
        · simp

/-- A while loop whose test, measure and steps fail or compute `t`, `μ` and `g` fails or
computes `whileLoop`. -/
theorem whileRun_agrees {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → σ)
    (ht : ∀ s, Agrees (test (encode s)) (t s)) (hm : ∀ s, Agrees (measure (encode s)) (μ s))
    (h : ∀ s, t s = true → Agrees (step (encode s)) (.ok (encode (g s)))) (s : σ) :
    Agrees (whileRun test measure step (encode s)) (.ok (encode (whileLoop t μ g s))) := by
  unfold whileRun whileLoop
  exact andThen_agrees (hm s) (whileMeaning_agrees test measure step encode t μ g ht hm h _ s _)

theorem whileMeaning_computes {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → σ)
    (P : σ → Prop) (ht : ∀ s, P s → test (encode s) = give (t s)) (hm : ∀ s, P s → measure (encode s) = give (μ s))
    (hP : ∀ s, P s → t s = true → P (g s))
    (h : ∀ s, P s → t s = true → step (encode s) = give (.ok (encode (g s))))
    (hdec : ∀ s, P s → t s = true → (BitVec.sle 0 (μ s) && BitVec.slt (μ (g s)) (μ s)) = true) :
    ∀ (n : Nat) (s : σ), P s → 0 < n → (μ s).toInt + 2 ≤ n →
      whileMeaning test measure step n (encode s) (μ s) = give (.ok (encode (whileFold t g n s)))
  | 0, _, _, hn, _ => absurd hn (Nat.lt_irrefl 0)
  | n + 1, s, hPs, _, hn => by
      simp only [whileMeaning, whileFold, ht s hPs, give, andThen_pure_some]
      cases hts : t s
      · simp
      · have hd := hdec s hPs hts
        simp only [Bool.and_eq_true] at hd
        simp only [if_true, hd.1]
        rw [h s hPs hts]
        simp only [give, andThen_pure_some]
        rw [hm (g s) (hP s hPs hts)]
        simp only [give, andThen_pure_some, hd.2, if_true]
        have h1 := hd.1
        have h2 := hd.2
        simp [BitVec.slt_iff_toInt_lt, BitVec.sle_iff_toInt_le] at h1 h2
        exact whileMeaning_computes test measure step encode t μ g P ht hm hP h hdec n (g s) (hP s hPs hts)
          (by omega) (by omega)

/-- A while loop whose test, measure and steps compute `t`, `μ` and `g`, where the measure is at
least 0 whenever the test holds and every step lowers it, computes `whileLoop`. Steps may assume
an invariant `P`. -/
theorem whileRun_computes {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → σ)
    (P : σ → Prop) (ht : ∀ s, P s → test (encode s) = give (t s)) (hm : ∀ s, P s → measure (encode s) = give (μ s))
    (hP : ∀ s, P s → t s = true → P (g s))
    (h : ∀ s, P s → t s = true → step (encode s) = give (.ok (encode (g s))))
    (hdec : ∀ s, P s → t s = true → (BitVec.sle 0 (μ s) && BitVec.slt (μ (g s)) (μ s)) = true)
    (s : σ) (hP0 : P s) :
    whileRun test measure step (encode s) = give (.ok (encode (whileLoop t μ g s))) := by
  unfold whileRun whileLoop
  rw [hm s hP0]
  simp only [give, andThen_pure_some]
  exact whileMeaning_computes test measure step encode t μ g P ht hm hP h hdec _ s hP0 (by omega) (by omega)

theorem whileMeaning_break_agrees {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → Except σ σ)
    (ht : ∀ s, Agrees (test (encode s)) (t s)) (hm : ∀ s, Agrees (measure (encode s)) (μ s))
    (h : ∀ s, t s = true → Agrees (step (encode s)) (encodeBreak encode (g s))) :
    ∀ (n : Nat) (s : σ) (m : BitVec 64), Agrees (whileMeaning test measure step n (encode s) m)
      (.ok (encode (whileBreakFold t g n s)))
  | 0, _, _ => by simp [whileMeaning]
  | n + 1, s, m => by
      simp only [whileMeaning, whileBreakFold]
      refine andThen_agrees (ht s) ?_
      cases hts : t s
      · simp [give]
      · simp only [if_true]
        split
        · refine andThen_agrees (h s hts) ?_
          cases g s with
          | error final => simp [give]
          | ok next =>
            simp only [encodeBreak]
            refine andThen_agrees (hm next) ?_
            split
            · exact whileMeaning_break_agrees test measure step encode t μ g ht hm h n next _
            · simp
        · simp

/-- A while loop that may break, whose test, measure and steps fail or compute `t`, `μ` and `g`,
fails or computes `whileBreak`. -/
theorem whileRun_break_agrees {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → Except σ σ)
    (ht : ∀ s, Agrees (test (encode s)) (t s)) (hm : ∀ s, Agrees (measure (encode s)) (μ s))
    (h : ∀ s, t s = true → Agrees (step (encode s)) (encodeBreak encode (g s))) (s : σ) :
    Agrees (whileRun test measure step (encode s)) (.ok (encode (whileBreak t μ g s))) := by
  unfold whileRun whileBreak
  exact andThen_agrees (hm s) (whileMeaning_break_agrees test measure step encode t μ g ht hm h _ s _)

theorem whileMeaning_break_computes {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → Except σ σ)
    (P : σ → Prop) (ht : ∀ s, P s → test (encode s) = give (t s)) (hm : ∀ s, P s → measure (encode s) = give (μ s))
    (hP : ∀ s, P s → t s = true → keeps P (g s))
    (h : ∀ s, P s → t s = true → step (encode s) = give (encodeBreak encode (g s)))
    (hdec : ∀ s, P s → t s = true → BitVec.sle 0 (μ s) = true ∧ lowers μ s (g s)) :
    ∀ (n : Nat) (s : σ), P s → 0 < n → (μ s).toInt + 2 ≤ n →
      whileMeaning test measure step n (encode s) (μ s) = give (.ok (encode (whileBreakFold t g n s)))
  | 0, _, _, hn, _ => absurd hn (Nat.lt_irrefl 0)
  | n + 1, s, hPs, _, hn => by
      simp only [whileMeaning, whileBreakFold, ht s hPs, give, andThen_pure_some]
      cases hts : t s
      · simp
      · obtain ⟨h0, hd⟩ := hdec s hPs hts
        have hk := hP s hPs hts
        simp only [if_true, h0]
        rw [h s hPs hts]
        cases hg : g s with
        | error final => simp [give]
        | ok next =>
          rw [hg] at hd hk
          simp only [lowers_ok, keeps_ok] at hd hk
          simp only [encodeBreak, give, andThen_pure_some]
          rw [hm next hk]
          simp only [give, andThen_pure_some, hd, if_true]
          have h1 := h0
          have h2 := hd
          simp [BitVec.slt_iff_toInt_lt, BitVec.sle_iff_toInt_le] at h1 h2
          exact whileMeaning_break_computes test measure step encode t μ g P ht hm hP h hdec n next hk
            (by omega) (by omega)

/-- A while loop that may break computes `whileBreak` when the measure is at least 0 whenever the
test holds and every step that goes on lowers it. Steps may assume an invariant `P`. -/
theorem whileRun_break_computes {F σ : Type} (test : List (Value F) → Meaning Bool)
    (measure : List (Value F) → Meaning (BitVec 64)) (step : List (Value F) → Meaning (Except (Ended F) (List (Value F))))
    (encode : σ → List (Value F)) (t : σ → Bool) (μ : σ → BitVec 64) (g : σ → Except σ σ)
    (P : σ → Prop) (ht : ∀ s, P s → test (encode s) = give (t s)) (hm : ∀ s, P s → measure (encode s) = give (μ s))
    (hP : ∀ s, P s → t s = true → keeps P (g s))
    (h : ∀ s, P s → t s = true → step (encode s) = give (encodeBreak encode (g s)))
    (hdec : ∀ s, P s → t s = true → BitVec.sle 0 (μ s) = true ∧ lowers μ s (g s))
    (s : σ) (hP0 : P s) :
    whileRun test measure step (encode s) = give (.ok (encode (whileBreak t μ g s))) := by
  unfold whileRun whileBreak
  rw [hm s hP0]
  simp only [give, andThen_pure_some]
  exact whileMeaning_break_computes test measure step encode t μ g P ht hm hP h hdec _ s hP0 (by omega) (by omega)

section
variable {F : Type} [FloatOps F]

/-- Integer division and remainder truncate toward zero, as in the compiled code. -/
def intBinary (op : BinaryOp) (a b : BitVec 64) : Option (Value F) :=
  match op with
  | .add => some (.int (a + b))
  | .sub => some (.int (a - b))
  | .mul => some (.int (a * b))
  | .div => if b = 0 ∨ (a = BitVec.intMin 64 ∧ b = -1) then none else some (.int (a.sdiv b))
  | .rem => if b = 0 ∨ (a = BitVec.intMin 64 ∧ b = -1) then none else some (.int (a.srem b))
  | .eq => some (.bool (a == b))
  | .ne => some (.bool (a != b))
  | .lt => some (.bool (a.slt b))
  | .le => some (.bool (a.sle b))
  | .gt => some (.bool (b.slt a))
  | .ge => some (.bool (b.sle a))
  | _ => none

def floatBinary (op : BinaryOp) (a b : F) : Option (Value F) :=
  match op with
  | .add => some (.float (a + b))
  | .sub => some (.float (a - b))
  | .mul => some (.float (a * b))
  | .div => some (.float (a / b))
  | .eq => some (.bool (a == b))
  | .ne => some (.bool (a != b))
  | .lt => some (.bool (decide (a < b)))
  | .le => some (.bool (decide (a ≤ b)))
  | .gt => some (.bool (decide (a > b)))
  | .ge => some (.bool (decide (a ≥ b)))
  | _ => none

def boolBinary (op : BinaryOp) (a b : Bool) : Option (Value F) :=
  match op with
  | .and => some (.bool (a && b))
  | .or => some (.bool (a || b))
  | .eq => some (.bool (a == b))
  | .ne => some (.bool (a != b))
  | _ => none

def applyBinary (op : BinaryOp) : Value F → Value F → Option (Value F)
  | .int a, .int b => intBinary op a b
  | .float a, .float b => floatBinary op a b
  | .bool a, .bool b => boolBinary op a b
  | _, _ => none

def applyUnary : UnaryOp → Value F → Option (Value F)
  | .neg, .int a => some (.int (-a))
  | .neg, .float a => some (.float (-a))
  | .sqrt, .float a => some (.float (FloatOps.sqrt a))
  | .not, .bool a => some (.bool (!a))
  | _, _ => none

def asBool : Value F → Option Bool
  | .bool b => some b
  | _ => none

def fieldOf (i : Nat) : Value F → Option (Value F)
  | .struct fields => fields[i]?
  | _ => none

def asList : Value F → Option (List (Value F))
  | .list values => some values
  | _ => none

def asInt : Value F → Option (BitVec 64)
  | .int n => some n
  | _ => none

/-- Out of range fails, as the compiled code aborts. -/
def indexOf : Value F → Value F → Option (Value F)
  | .list values, .int i => if i.msb then none else values[i.toNat]?
  | _, _ => none

def lengthOf : Value F → Option (Value F)
  | .list values => some (.int (BitVec.ofNat 64 values.length))
  | _ => none

/-- What a loop step leaves: the updated state (also at a `continue`), the state at a `break`, or
the returned value. -/
def stateAfter (state : List Nat) : Outcome F → Meaning (Except (Ended F) (List (Value F)))
  | .continued env => andThen (fromOption (lookupAll env state)) fun values => give (.ok values)
  | .skipped env => andThen (fromOption (lookupAll env state)) fun values => give (.ok values)
  | .stopped env => andThen (fromOption (lookupAll env state)) fun values => give (.error (.ok values))
  | .returned v => give (.error (.error v))

/-- After a loop: the function returns, or continues with the final state. -/
def loopOutcome (env : Env F) (state : List Nat) : Ended F → Meaning (Outcome F)
  | .error v => give (.returned v)
  | .ok final => give (.continued (extendAll env state final))

def resultOf : Outcome F → Meaning (Value F)
  | .returned v => give v
  | .continued _ => .pure none
  | .stopped _ => .pure none
  | .skipped _ => .pure none

def bindParameters (parameters : List Nat) (arguments : List (Value F)) : Env F :=
  (parameters.zip arguments).foldl (fun e (p, v) => Env.extend e p v) (fun _ => none)

/-- How a body calls functions: by position, with argument values. -/
abbrev Caller (F : Type) := Nat → List (Value F) → Meaning (Value F)

mutual
/-- `none` means the program went wrong: what the compiled code aborts on, or a type error. -/
def evalExpr (call : Caller F) (env : Env F) : Expr → Meaning (Value F)
  | .int n => give (.int (BitVec.ofInt 64 n))
  | .float q => give (.float (FloatOps.ofLiteral q))
  | .bool b => give (.bool b)
  | .var name => fromOption (env name)
  | .uniform => .uniform fun u => give (.float (FloatOps.ofReal u))
  | .construct fields => andThen (evalArgs call env fields) fun values => give (.struct values)
  | .field e i => andThen (evalExpr call env e) fun v => fromOption (fieldOf i v)
  | .listOf elements => andThen (evalArgs call env elements) fun values => give (.list values)
  | .length e => andThen (evalExpr call env e) fun v => fromOption (lengthOf v)
  | .index l i =>
      andThen (evalExpr call env l) fun lv =>
      andThen (evalExpr call env i) fun iv => fromOption (indexOf lv iv)
  | .unary op e => andThen (evalExpr call env e) fun v => fromOption (applyUnary op v)
  | .binary .and l r =>
      andThen (evalExpr call env l) fun a => andThen (fromOption (asBool a)) fun x =>
        if x then evalExpr call env r else give (.bool false)
  | .binary .or l r =>
      andThen (evalExpr call env l) fun a => andThen (fromOption (asBool a)) fun x =>
        if x then give (.bool true) else evalExpr call env r
  | .binary op l r =>
      andThen (evalExpr call env l) fun a =>
      andThen (evalExpr call env r) fun b => fromOption (applyBinary op a b)
  | .call index arguments => andThen (evalArgs call env arguments) fun values => call index values

def evalArgs (call : Caller F) (env : Env F) : List Expr → Meaning (List (Value F))
  | [] => give []
  | e :: rest =>
      andThen (evalExpr call env e) fun v =>
      andThen (evalArgs call env rest) fun vs => give (v :: vs)
end

mutual
/-- One statement: it returns, or continues with the environment it leaves. -/
def execOne (call : Caller F) (env : Env F) : Stmt → Meaning (Outcome F)
  | .ret e => andThen (evalExpr call env e) fun v => give (.returned v)
  | .loopWhile state test measure body =>
      andThen (fromOption (lookupAll env state)) fun initial =>
      andThen (whileRun
          (fun current => andThen (evalExpr call (extendAll env state current) test) fun v => fromOption (asBool v))
          (fun current => andThen (evalExpr call (extendAll env state current) measure) fun v => fromOption (asInt v))
          (fun current => andThen (exec call (extendAll env state current) body) (stateAfter state))
        initial) (loopOutcome env state)
  | .stop => give (.stopped env)
  | .skip => give (.skipped env)
  | .bind name e => andThen (evalExpr call env e) fun v => give (.continued (Env.extend env name v))
  | .branch c yes no =>
      andThen (evalExpr call env c) fun v =>
      andThen (fromOption (asBool v)) fun b =>
        if b = true then exec call env yes else exec call env no
  | .loop state element source body =>
      andThen (evalExpr call env source) fun v =>
      andThen (fromOption (asList v)) fun elements =>
      andThen (fromOption (lookupAll env state)) fun initial =>
      andThen (loopMeaning (fun current x =>
          andThen (exec call (Env.extend (extendAll env state current) element x) body) (stateAfter state))
        initial elements) (loopOutcome env state)
  | .loopRange state element low high body =>
      andThen (evalExpr call env low) fun lv =>
      andThen (evalExpr call env high) fun hv =>
      andThen (fromOption (asInt lv)) fun a =>
      andThen (fromOption (asInt hv)) fun b =>
      andThen (fromOption (lookupAll env state)) fun initial =>
      andThen (loopMeaning (fun current x =>
          andThen (exec call (Env.extend (extendAll env state current) element x) body) (stateAfter state))
        initial ((intRange a b).map Value.int)) (loopOutcome env state)

/-- Statements run until a `return`, or to their end with the environment they leave. -/
def exec (call : Caller F) (env : Env F) : List Stmt → Meaning (Outcome F)
  | [] => give (.continued env)
  | s :: rest => andThen (execOne call env s) fun o => match o with
      | .returned v => give (.returned v)
      | .continued after => exec call after rest
      | .stopped after => give (.stopped after)
      | .skipped after => give (.skipped after)
end

/-- The functions a body may call: those before it. -/
def below (call : Caller F) (index : Nat) : Caller F := fun j values => if j < index then call j values else .pure none

@[simp] theorem below_of_lt {call : Caller F} {index j : Nat} {values : List (Value F)} (h : j < index) :
    below call index j values = call j values := by simp [below, h]

def measureOf (call : Caller F) (parameters : List Nat) (μ : Expr) (arguments : List (Value F)) : Meaning (BitVec 64) :=
  andThen (evalExpr call (bindParameters parameters arguments) μ) fun v => fromOption (asInt v)

/-- A recursive function, at most `fuel` calls deep: each recursive call must lower the measure
`m` while keeping it at least 0, or it fails, as the compiled code aborts. -/
def runMeasured (call : Caller F) (index : Nat) (parameters : List Nat) (μ : Expr) (body : List Stmt) :
    Nat → List (Value F) → BitVec 64 → Meaning (Value F)
  | 0, _, _ => .pure none
  | fuel + 1, arguments, m =>
    andThen (exec (fun j values =>
        if j = index then
          if values.length ≠ parameters.length then .pure none else
          andThen (measureOf call parameters μ values) fun m' =>
            if (BitVec.sle 0 m' && BitVec.slt m' m) = true then runMeasured call index parameters μ body fuel values m'
            else .pure none
        else call j values)
      (bindParameters parameters arguments) body) resultOf

/-- A call from outside: the measure on entry bounds the depth. Only recursive calls check it. -/
def runRecursive (call : Caller F) (index : Nat) (parameters : List Nat) (μ : Expr) (body : List Stmt)
    (arguments : List (Value F)) : Meaning (Value F) :=
  andThen (measureOf call parameters μ arguments) fun m =>
    runMeasured call index parameters μ body (m.toInt.toNat + 1) arguments m

/-- Calling the function at position `index`: its body can call only the functions before it, so
in a program of `n` functions a depth of `n` never runs out. Structural recursion on the depth
keeps evaluation cheap for Lean's kernel. -/
def callAt (program : List Function) : Nat → Nat → List (Value F) → Meaning (Value F)
  | 0, _, _ => .pure none
  | depth + 1, index, arguments =>
    if index ≤ depth then
      match program[index]? with
      | none => .pure none
      | some f =>
        if arguments.length ≠ f.parameters.length then .pure none else
        match f.measure with
        | none => andThen (exec (below (callAt program depth) index) (bindParameters f.parameters arguments) f.body) resultOf
        | some μ => runRecursive (below (callAt program depth) index) index f.parameters μ f.body arguments
    else .pure none

/-- A recursive function whose measure agrees with `μ`, and whose one step agrees with `f` when
its recursive calls do, fails or computes `f` with as much fuel as the evaluator gives it. -/
theorem runRecursive_agrees {σ : Type} (call : Caller F) (index : Nat) (parameters : List Nat) (μE : Expr)
    (body : List Stmt) (encode : σ → List (Value F)) (μ : σ → BitVec 64) (f : Nat → σ → Value F)
    (hm : ∀ s, Agrees (measureOf call parameters μE (encode s)) (μ s))
    (hstep : ∀ fuel s,
      (∀ s', Agrees (runMeasured call index parameters μE body fuel (encode s') (μ s')) (f fuel s')) →
      Agrees (runMeasured call index parameters μE body (fuel + 1) (encode s) (μ s)) (f (fuel + 1) s))
    (s : σ) : Agrees (runRecursive call index parameters μE body (encode s)) (f ((μ s).toInt.toNat + 1) s) := by
  have key : ∀ fuel s, Agrees (runMeasured call index parameters μE body fuel (encode s) (μ s)) (f fuel s) := by
    intro fuel
    induction fuel with
    | zero => intro s; simp [runMeasured]
    | succ n ih => intro s; exact hstep n s ih
  unfold runRecursive
  exact andThen_agrees (hm s) (key _ s)

/-- A recursive function whose measure and one step compute `μ` and `f`, where the step may
assume its recursive calls do when they keep `P` and lower the measure, computes `f`. -/
theorem runRecursive_computes {σ : Type} (call : Caller F) (index : Nat) (parameters : List Nat) (μE : Expr)
    (body : List Stmt) (encode : σ → List (Value F)) (μ : σ → BitVec 64) (f : Nat → σ → Value F) (P : σ → Prop)
    (hm : ∀ s, P s → measureOf call parameters μE (encode s) = give (μ s))
    (hstep : ∀ fuel s, P s →
      (∀ s', P s' → BitVec.sle 0 (μ s') = true → BitVec.slt (μ s') (μ s) = true →
        runMeasured call index parameters μE body fuel (encode s') (μ s') = give (f fuel s')) →
      runMeasured call index parameters μE body (fuel + 1) (encode s) (μ s) = give (f (fuel + 1) s))
    (s : σ) (hP : P s) :
    runRecursive call index parameters μE body (encode s) = give (f ((μ s).toInt.toNat + 1) s) := by
  have key : ∀ fuel s, P s → (μ s).toInt.toNat < fuel →
      runMeasured call index parameters μE body fuel (encode s) (μ s) = give (f fuel s) := by
    intro fuel
    induction fuel with
    | zero => intro s _ h; omega
    | succ n ih =>
      intro s hPs hlt
      refine hstep n s hPs (fun s' hP' h0' hlt' => ih s' hP' ?_)
      simp [BitVec.slt_iff_toInt_lt, BitVec.sle_iff_toInt_le] at hlt' h0'
      omega
  unfold runRecursive
  rw [hm s hP]
  simp only [give, andThen_pure_some]
  exact key _ s hP (by omega)

/-- Calling the function at position `index` with argument values. -/
def call (program : List Function) (index : Nat) (arguments : List (Value F)) : Meaning (Value F) :=
  callAt program program.length index arguments


end

end Kern
