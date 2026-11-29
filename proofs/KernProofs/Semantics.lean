-- The meaning of Kern's core: programs as data, and an evaluator that defines what they compute.
-- Int is 64-bit two's complement, as the compiled code behaves. Float is a parameter: any type with
-- the operations below, so that proofs can use ℝ while the machine uses IEEE floats.
import Mathlib

namespace Kern

/-- What a Float must provide. ℝ is an instance; the machine's IEEE type is another. -/
class FloatOps (F : Type) where
  zero : F
  ofLiteral : ℚ → F
  add : F → F → F
  sub : F → F → F
  mul : F → F → F
  div : F → F → F
  neg : F → F
  lt : F → F → Bool
  le : F → F → Bool
  eq : F → F → Bool

noncomputable instance : FloatOps ℝ where
  zero := 0
  ofLiteral q := q
  add := (· + ·)
  sub := (· - ·)
  mul := (· * ·)
  div := (· / ·)
  neg := (- ·)
  lt a b := decide (a < b)
  le a b := decide (a ≤ b)
  eq a b := decide (a = b)

inductive Value (F : Type) where
  | int : BitVec 64 → Value F
  | float : F → Value F
  | bool : Bool → Value F

inductive Expr where
  | int : Int → Expr
  | float : ℚ → Expr
  | bool : Bool → Expr
  | var : String → Expr
  | unary : String → Expr → Expr
  | binary : String → Expr → Expr → Expr
  | call : String → List Expr → Expr

inductive Stmt where
  | bind : String → Expr → Stmt
  | ret : Expr → Stmt
  | branch : Expr → List Stmt → List Stmt → Stmt

structure Function where
  name : String
  parameters : List String
  body : List Stmt

abbrev Env (F : Type) := String → Option (Value F)

def Env.extend {F : Type} (env : Env F) (name : String) (v : Value F) : Env F :=
  fun n => if n = name then some v else env n

section
variable {F : Type} [FloatOps F]

/-- Integer division and remainder of the compiled code: truncation toward zero, and a zero
divisor gives 0, as `sdiv` and `srem` would not; Kern code must not divide by zero. -/
def intBinary (op : String) (a b : BitVec 64) : Option (Value F) :=
  match op with
  | "+" => some (.int (a + b))
  | "-" => some (.int (a - b))
  | "*" => some (.int (a * b))
  | "/" => some (.int (a.sdiv b))
  | "%" => some (.int (a.srem b))
  | "==" => some (.bool (a == b))
  | "!=" => some (.bool (a != b))
  | "<" => some (.bool (a.slt b))
  | "<=" => some (.bool (a.sle b))
  | ">" => some (.bool (b.slt a))
  | ">=" => some (.bool (b.sle a))
  | _ => none

def floatBinary (op : String) (a b : F) : Option (Value F) :=
  match op with
  | "+" => some (.float (FloatOps.add a b))
  | "-" => some (.float (FloatOps.sub a b))
  | "*" => some (.float (FloatOps.mul a b))
  | "/" => some (.float (FloatOps.div a b))
  | "==" => some (.bool (FloatOps.eq a b))
  | "!=" => some (.bool (!FloatOps.eq a b))
  | "<" => some (.bool (FloatOps.lt a b))
  | "<=" => some (.bool (FloatOps.le a b))
  | ">" => some (.bool (FloatOps.lt b a))
  | ">=" => some (.bool (FloatOps.le b a))
  | _ => none

def boolBinary (op : String) (a b : Bool) : Option (Value F) :=
  match op with
  | "and" => some (.bool (a && b))
  | "or" => some (.bool (a || b))
  | "==" => some (.bool (a == b))
  | "!=" => some (.bool (a != b))
  | _ => none

def applyBinary (op : String) : Value F → Value F → Option (Value F)
  | .int a, .int b => intBinary op a b
  | .float a, .float b => floatBinary op a b
  | .bool a, .bool b => boolBinary op a b
  | _, _ => none

def applyUnary (op : String) : Value F → Option (Value F)
  | .int a => if op = "-" then some (.int (-a)) else none
  | .float a => if op = "-" then some (.float (FloatOps.neg a)) else none
  | .bool a => if op = "not" then some (.bool (!a)) else none

mutual
/-- Evaluation with fuel: every program has a meaning, and `none` means it ran out of fuel or
went wrong (a type error, an unknown name). Functions are looked up in `program`. -/
def evalExpr (program : List Function) : Nat → Env F → Expr → Option (Value F)
  | 0, _, _ => none
  | _ + 1, _, .int n => some (.int (BitVec.ofInt 64 n))
  | _ + 1, _, .float q => some (.float (FloatOps.ofLiteral q))
  | _ + 1, _, .bool b => some (.bool b)
  | _ + 1, env, .var name => env name
  | fuel + 1, env, .unary op e => do
      let v ← evalExpr program fuel env e
      applyUnary op v
  | fuel + 1, env, .binary op l r => do
      let a ← evalExpr program fuel env l
      let b ← evalExpr program fuel env r
      applyBinary op a b
  | fuel + 1, env, .call name arguments => do
      let f ← program.find? (·.name = name)
      let values ← evalArgs program fuel env arguments
      if values.length ≠ f.parameters.length then none else
      let callee := (f.parameters.zip values).foldl (fun e (p, v) => Env.extend e p v) (fun _ => none)
      evalBody program fuel callee f.body

def evalArgs (program : List Function) : Nat → Env F → List Expr → Option (List (Value F))
  | 0, _, _ => none
  | _ + 1, _, [] => some []
  | fuel + 1, env, e :: rest => do
      let v ← evalExpr program fuel env e
      let vs ← evalArgs program fuel env rest
      pure (v :: vs)

/-- A body runs statements until a `return`. -/
def evalBody (program : List Function) : Nat → Env F → List Stmt → Option (Value F)
  | 0, _, _ => none
  | _ + 1, _, [] => none
  | fuel + 1, env, .ret e :: _ => evalExpr program fuel env e
  | fuel + 1, env, .bind name e :: rest => do
      let v ← evalExpr program fuel env e
      evalBody program fuel (Env.extend env name v) rest
  | fuel + 1, env, .branch c yes no :: rest => do
      let v ← evalExpr program fuel env c
      match v with
      | .bool true => evalBody program fuel env (yes ++ rest)
      | .bool false => evalBody program fuel env (no ++ rest)
      | _ => none
end

/-- Calling a function by name with argument values. -/
def call (program : List Function) (fuel : Nat) (name : String) (arguments : List (Value F)) :
    Option (Value F) := do
  let f ← program.find? (·.name = name)
  if arguments.length ≠ f.parameters.length then none else
  let env := (f.parameters.zip arguments).foldl (fun e (p, v) => Env.extend e p v) (fun _ => none)
  evalBody program fuel env f.body

end

end Kern
