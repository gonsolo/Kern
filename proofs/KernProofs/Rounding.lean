-- Rounding errors: machine floats as exact arithmetic followed by rounding, and a float type that
-- runs a program exactly and on the machine at once, with a bound on the difference.
import KernProofs.Semantics

namespace Kern

/-- Rounding with relative error at most `u`. IEEE round-to-nearest is such a model, with
u = 2^-53 for doubles and 2^-24 for singles, as long as nothing overflows or underflows. -/
structure RoundingModel (u : ℝ) where
  round : ℝ → ℝ
  bound : ∀ x, |round x - x| ≤ u * |x|

/-- The machine's floats under a rounding model: every operation rounds its exact result. -/
structure Machine {u : ℝ} (M : RoundingModel u) where
  value : ℝ

noncomputable instance {u : ℝ} (M : RoundingModel u) : FloatOps (Machine M) where
  add a b := ⟨M.round (a.value + b.value)⟩
  sub a b := ⟨M.round (a.value - b.value)⟩
  mul a b := ⟨M.round (a.value * b.value)⟩
  div a b := ⟨M.round (a.value / b.value)⟩
  neg a := ⟨-a.value⟩
  lt a b := a.value < b.value
  le a b := a.value ≤ b.value
  beq a b := decide (a.value = b.value)
  default := ⟨0⟩
  ofLiteral q := ⟨M.round q⟩
  ofReal r := ⟨M.round r⟩
  sqrt a := ⟨M.round (Real.sqrt a.value)⟩
  decLt a b := Real.decidableLT a.value b.value
  decLe a b := Real.decidableLE a.value b.value

/-- A float run exactly and on the machine at once, with a bound on the exact magnitude and on
the difference, if there is one yet: division and square roots have none so far. Comparisons
follow the machine, so the run takes the machine's branches. -/
structure Tracked {u : ℝ} (M : RoundingModel u) where
  exact : ℝ
  machine : ℝ
  size : ℝ
  error : ℝ
  bounded : Bool

namespace Tracked
variable {u : ℝ} {M : RoundingModel u}

def Valid (t : Tracked M) : Prop := t.bounded = true → |t.exact| ≤ t.size ∧ |t.machine - t.exact| ≤ t.error

def input (x : ℝ) : Tracked M := ⟨x, x, |x|, 0, true⟩

noncomputable def literal (x : ℝ) : Tracked M := ⟨x, M.round x, |x|, u * |x|, true⟩

noncomputable def add (a b : Tracked M) : Tracked M :=
  ⟨a.exact + b.exact, M.round (a.machine + b.machine), a.size + b.size,
   a.error + b.error + u * (a.size + b.size + a.error + b.error), a.bounded && b.bounded⟩

noncomputable def mul (a b : Tracked M) : Tracked M :=
  let p := a.size * b.error + b.size * a.error + a.error * b.error
  ⟨a.exact * b.exact, M.round (a.machine * b.machine), a.size * b.size,
   p + u * (a.size * b.size + p), a.bounded && b.bounded⟩

def neg (a : Tracked M) : Tracked M := ⟨-a.exact, -a.machine, a.size, a.error, a.bounded⟩

noncomputable def unbounded (exact machine : ℝ) : Tracked M := ⟨exact, M.round machine, 0, 0, false⟩

noncomputable instance : FloatOps (Tracked M) where
  add := add
  sub a b := add a (neg b)
  mul := mul
  div a b := unbounded (a.exact / b.exact) (a.machine / b.machine)
  neg := neg
  lt a b := a.machine < b.machine
  le a b := a.machine ≤ b.machine
  beq a b := decide (a.machine = b.machine)
  default := input 0
  ofLiteral q := literal q
  ofReal r := literal r
  sqrt a := unbounded (Real.sqrt a.exact) (Real.sqrt a.machine)
  decLt a b := Real.decidableLT a.machine b.machine
  decLe a b := Real.decidableLE a.machine b.machine

@[simp] theorem machine_add (a b : Tracked M) : (a + b).machine = M.round (a.machine + b.machine) := rfl
@[simp] theorem exact_add (a b : Tracked M) : (a + b).exact = a.exact + b.exact := rfl
@[simp] theorem size_add (a b : Tracked M) : (a + b).size = a.size + b.size := rfl
@[simp] theorem error_add (a b : Tracked M) :
    (a + b).error = a.error + b.error + u * (a.size + b.size + a.error + b.error) := rfl
@[simp] theorem bounded_add (a b : Tracked M) : (a + b).bounded = (a.bounded && b.bounded) := rfl
@[simp] theorem machine_mul (a b : Tracked M) : (a * b).machine = M.round (a.machine * b.machine) := rfl
@[simp] theorem exact_mul (a b : Tracked M) : (a * b).exact = a.exact * b.exact := rfl
@[simp] theorem size_mul (a b : Tracked M) : (a * b).size = a.size * b.size := rfl
@[simp] theorem error_mul (a b : Tracked M) : (a * b).error =
    (a.size * b.error + b.size * a.error + a.error * b.error)
      + u * (a.size * b.size + (a.size * b.error + b.size * a.error + a.error * b.error)) := rfl
@[simp] theorem bounded_mul (a b : Tracked M) : (a * b).bounded = (a.bounded && b.bounded) := rfl
@[simp] theorem machine_neg (a : Tracked M) : (-a).machine = -a.machine := rfl
@[simp] theorem exact_neg (a : Tracked M) : (-a).exact = -a.exact := rfl
@[simp] theorem size_neg (a : Tracked M) : (-a).size = a.size := rfl
@[simp] theorem error_neg (a : Tracked M) : (-a).error = a.error := rfl
@[simp] theorem bounded_neg (a : Tracked M) : (-a).bounded = a.bounded := rfl
theorem sub_def (a b : Tracked M) : a - b = a + -b := rfl
@[simp] theorem machine_sub (a b : Tracked M) : (a - b).machine = M.round (a.machine - b.machine) := by
  show M.round (a.machine + -b.machine) = _; rw [← sub_eq_add_neg]
@[simp] theorem exact_sub (a b : Tracked M) : (a - b).exact = a.exact - b.exact := by
  show a.exact + -b.exact = _; rw [← sub_eq_add_neg]
@[simp] theorem size_sub (a b : Tracked M) : (a - b).size = a.size + b.size := rfl
@[simp] theorem error_sub (a b : Tracked M) :
    (a - b).error = a.error + b.error + u * (a.size + b.size + a.error + b.error) := rfl
@[simp] theorem bounded_sub (a b : Tracked M) : (a - b).bounded = (a.bounded && b.bounded) := rfl
@[simp] theorem input_exact (x : ℝ) : (input (M := M) x).exact = x := rfl
@[simp] theorem input_machine (x : ℝ) : (input (M := M) x).machine = x := rfl
@[simp] theorem input_size (x : ℝ) : (input (M := M) x).size = |x| := rfl
@[simp] theorem input_error (x : ℝ) : (input (M := M) x).error = 0 := rfl
@[simp] theorem input_bounded (x : ℝ) : (input (M := M) x).bounded = true := rfl
@[simp] theorem literal_exact (q : ℚ) : (FloatOps.ofLiteral q : Tracked M).exact = q := rfl
@[simp] theorem literal_machine (q : ℚ) : (FloatOps.ofLiteral q : Tracked M).machine = M.round q := rfl
@[simp] theorem literal_size (q : ℚ) : (FloatOps.ofLiteral q : Tracked M).size = |(q : ℝ)| := rfl
@[simp] theorem literal_error (q : ℚ) : (FloatOps.ofLiteral q : Tracked M).error = u * |(q : ℝ)| := rfl
@[simp] theorem literal_bounded (q : ℚ) : (FloatOps.ofLiteral q : Tracked M).bounded = true := rfl
@[simp] theorem lt_machine (a b : Tracked M) : (a < b) = (a.machine < b.machine) := rfl
@[simp] theorem le_machine (a b : Tracked M) : (a ≤ b) = (a.machine ≤ b.machine) := rfl

theorem valid_input (x : ℝ) : Valid (input (M := M) x) := by simp [Valid, input]

theorem valid_ofLiteral (q : ℚ) : Valid (FloatOps.ofLiteral q : Tracked M) :=
  fun _ => ⟨le_rfl, M.bound q⟩

theorem valid_add {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a + b) := by
  intro h
  simp only [machine_add, exact_add, size_add, error_add, bounded_add, Bool.and_eq_true] at h ⊢
  obtain ⟨sa, ha⟩ := ha h.1
  obtain ⟨sb, hb⟩ := hb h.2
  have hr := M.bound (a.machine + b.machine)
  have hs : |a.machine + b.machine - (a.exact + b.exact)| ≤ a.error + b.error := by
    calc _ = |(a.machine - a.exact) + (b.machine - b.exact)| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add ha hb)
  have hx : |a.exact + b.exact| ≤ a.size + b.size := (abs_add_le _ _).trans (add_le_add sa sb)
  have hm : |a.machine + b.machine| ≤ a.size + b.size + (a.error + b.error) := by
    calc _ = |(a.exact + b.exact) + (a.machine + b.machine - (a.exact + b.exact))| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add hx hs)
  have hu : 0 ≤ u := by
    have := M.bound 1; simp at this; linarith [abs_nonneg (M.round 1 - 1)]
  refine ⟨hx, ?_⟩
  calc _ = |(M.round (a.machine + b.machine) - (a.machine + b.machine)) + (a.machine + b.machine - (a.exact + b.exact))| := by ring_nf
    _ ≤ u * |a.machine + b.machine| + (a.error + b.error) := (abs_add_le _ _).trans (add_le_add hr hs)
    _ ≤ _ := by nlinarith

theorem valid_neg {a : Tracked M} (ha : Valid a) : Valid (-a) := by
  intro h
  obtain ⟨sa, ea⟩ := ha h
  simp only [machine_neg, exact_neg, size_neg, error_neg, bounded_neg, abs_neg] at h ⊢
  rw [show -a.machine - -a.exact = -(a.machine - a.exact) by ring, abs_neg]
  exact ⟨sa, ea⟩

theorem valid_sub {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a - b) :=
  valid_add ha (valid_neg hb)

theorem valid_mul {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a * b) := by
  intro h
  simp only [machine_mul, exact_mul, size_mul, error_mul, bounded_mul, Bool.and_eq_true] at h ⊢
  obtain ⟨sa, ha⟩ := ha h.1
  obtain ⟨sb, hb⟩ := hb h.2
  have hea : 0 ≤ a.error := (abs_nonneg _).trans ha
  have hsb : 0 ≤ b.size := (abs_nonneg _).trans sb
  set p := a.size * b.error + b.size * a.error + a.error * b.error
  have hr := M.bound (a.machine * b.machine)
  have hs : |a.machine * b.machine - a.exact * b.exact| ≤ p := by
    have e : a.machine * b.machine - a.exact * b.exact
        = a.exact * (b.machine - b.exact) + b.exact * (a.machine - a.exact)
          + (a.machine - a.exact) * (b.machine - b.exact) := by ring
    rw [e]
    refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans ?_) ?_)
    · rw [abs_mul, abs_mul]
      exact add_le_add (mul_le_mul sa hb (abs_nonneg _) ((abs_nonneg _).trans sa))
        (mul_le_mul sb ha (abs_nonneg _) hsb)
    · rw [abs_mul]; exact mul_le_mul ha hb (abs_nonneg _) hea
  have hx : |a.exact * b.exact| ≤ a.size * b.size := by
    rw [abs_mul]; exact mul_le_mul sa sb (abs_nonneg _) ((abs_nonneg _).trans sa)
  have hm : |a.machine * b.machine| ≤ a.size * b.size + p := by
    calc _ = |a.exact * b.exact + (a.machine * b.machine - a.exact * b.exact)| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add hx hs)
  have hu : 0 ≤ u := by
    have := M.bound 1; simp at this; linarith [abs_nonneg (M.round 1 - 1)]
  refine ⟨hx, ?_⟩
  calc _ = |(M.round (a.machine * b.machine) - a.machine * b.machine) + (a.machine * b.machine - a.exact * b.exact)| := by ring_nf
    _ ≤ u * |a.machine * b.machine| + p := (abs_add_le _ _).trans (add_le_add hr hs)
    _ ≤ _ := by nlinarith

theorem valid_unbounded (x m : ℝ) : Valid (unbounded (M := M) x m) := by simp [Valid, unbounded]
theorem valid_div {a b : Tracked M} : Valid (a / b) := valid_unbounded _ _
theorem valid_sqrt {a : Tracked M} : Valid (FloatOps.sqrt a) := valid_unbounded _ _

theorem valid_ite {c : Prop} [Decidable c] {a b : Tracked M} (ha : Valid a) (hb : Valid b) :
    Valid (if c then a else b) := by split <;> assumption

/-- The bound a valid run gives: machine and exact results differ by at most its error. -/
theorem error_bound {t : Tracked M} (h : Valid t) (hb : t.bounded = true) :
    |t.machine - t.exact| ≤ t.error := (h hb).2

end Tracked

@[simp] theorem Machine.value_add {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a + b).value = M.round (a.value + b.value) := rfl
@[simp] theorem Machine.value_sub {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a - b).value = M.round (a.value - b.value) := rfl
@[simp] theorem Machine.value_mul {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a * b).value = M.round (a.value * b.value) := rfl
@[simp] theorem Machine.value_neg {u : ℝ} {M : RoundingModel u} (a : Machine M) : (-a).value = -a.value := rfl
@[simp] theorem Machine.value_literal {u : ℝ} {M : RoundingModel u} (q : ℚ) :
    (FloatOps.ofLiteral q : Machine M).value = M.round q := rfl
@[simp] theorem Machine.lt_value {u : ℝ} {M : RoundingModel u} (a b : Machine M) : (a < b) = (a.value < b.value) := rfl
@[simp] theorem Machine.le_value {u : ℝ} {M : RoundingModel u} (a b : Machine M) : (a ≤ b) = (a.value ≤ b.value) := rfl

end Kern
