-- Rounding errors: machine floats as exact arithmetic followed by rounding, and a float type that
-- runs a program exactly and on the machine at once, with a bound on the difference.
import KernProofs.Semantics

namespace Kern

/-- Rounding with relative error at most `u`. IEEE round-to-nearest is such a model, with
u = 2^-53 for doubles and 2^-24 for singles, as long as nothing overflows or underflows. -/
structure RoundingModel (u : ℝ) where
  round : ℝ → ℝ
  bound : ∀ x, |round x - x| ≤ u * |x|

@[simp] theorem RoundingModel.round_zero {u : ℝ} (M : RoundingModel u) : M.round 0 = 0 := by
  simpa using M.bound 0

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

/-- A float run exactly and on the machine at once, with bounds: on the exact magnitude, below the
exact value (`low`, which equals it when `known`), and on the difference between the two runs.
A run is `bounded` unless it divided by, or took the square root of, a value not known to stay
positive. Comparisons follow the machine, so the run takes the machine's branches. -/
structure Tracked {u : ℝ} (M : RoundingModel u) where
  exact : ℝ
  machine : ℝ
  size : ℝ
  low : ℝ
  error : ℝ
  known : Bool
  bounded : Bool

namespace Tracked
variable {u : ℝ} {M : RoundingModel u}

def Valid (t : Tracked M) : Prop :=
  t.bounded = true → |t.exact| ≤ t.size ∧ t.low ≤ t.exact ∧ (t.known = true → t.low = t.exact) ∧
    |t.machine - t.exact| ≤ t.error

theorem u_nonneg (M : RoundingModel u) : 0 ≤ u := by
  have := M.bound 1; simp at this; linarith [abs_nonneg (M.round 1 - 1)]

/-- Rounding a result within `p` of an exact value of magnitude at most `S`. -/
theorem round_step {s x p S : ℝ} (hs : |s - x| ≤ p) (hx : |x| ≤ S) :
    |M.round s - x| ≤ p + u * (S + p) := by
  have hr := M.bound s
  have hu := u_nonneg M
  have hm : |s| ≤ S + p := by
    calc |s| = |x + (s - x)| := by ring_nf
      _ ≤ |x| + |s - x| := abs_add_le _ _
      _ ≤ _ := add_le_add hx hs
  calc |M.round s - x| = |(M.round s - s) + (s - x)| := by ring_nf
    _ ≤ |M.round s - s| + |s - x| := abs_add_le _ _
    _ ≤ u * |s| + p := add_le_add hr hs
    _ ≤ _ := by nlinarith

@[simp] def input (x : ℝ) : Tracked M :=
  { exact := x, machine := x, size := |x|, low := x, error := 0, known := true, bounded := true }

@[simp] noncomputable def literal (x : ℝ) : Tracked M :=
  { exact := x, machine := M.round x, size := |x|, low := x, error := u * |x|, known := true,
    bounded := true }

@[simp] noncomputable def add (a b : Tracked M) : Tracked M :=
  { exact := a.exact + b.exact, machine := M.round (a.machine + b.machine), size := a.size + b.size,
    low := a.low + b.low,
    error := (a.error + b.error) + u * ((a.size + b.size) + (a.error + b.error)),
    known := a.known && b.known, bounded := a.bounded && b.bounded }

@[simp] noncomputable def sub (a b : Tracked M) : Tracked M :=
  { exact := a.exact - b.exact, machine := M.round (a.machine - b.machine), size := a.size + b.size,
    low := if b.known then a.low - b.low else a.low - b.size,
    error := (a.error + b.error) + u * ((a.size + b.size) + (a.error + b.error)),
    known := a.known && b.known, bounded := a.bounded && b.bounded }

@[simp] noncomputable def mul (a b : Tracked M) : Tracked M :=
  let p := a.size * b.error + b.size * a.error + a.error * b.error
  { exact := a.exact * b.exact, machine := M.round (a.machine * b.machine), size := a.size * b.size,
    low := if a.known && b.known then a.low * b.low else -(a.size * b.size),
    error := p + u * (a.size * b.size + p), known := a.known && b.known,
    bounded := a.bounded && b.bounded }

@[simp] noncomputable def div (a b : Tracked M) : Tracked M :=
  let p := (b.size * a.error + a.size * b.error) / ((b.low - b.error) * b.low)
  { exact := a.exact / b.exact, machine := M.round (a.machine / b.machine), size := a.size / b.low,
    low := if a.known && b.known then a.low / b.low else -(a.size / b.low),
    error := p + u * (a.size / b.low + p), known := a.known && b.known,
    bounded := a.bounded && b.bounded && decide (b.error < b.low) }

@[simp] noncomputable def root (a : Tracked M) : Tracked M :=
  let p := a.error / a.low * Real.sqrt a.size
  { exact := Real.sqrt a.exact, machine := M.round (Real.sqrt a.machine), size := Real.sqrt a.size,
    low := Real.sqrt a.low, error := p + u * (Real.sqrt a.size + p), known := a.known,
    bounded := a.bounded && decide (a.error < a.low) }

@[simp] def neg (a : Tracked M) : Tracked M :=
  { exact := -a.exact, machine := -a.machine, size := a.size,
    low := if a.known then -a.low else -a.size, error := a.error, known := a.known,
    bounded := a.bounded }

noncomputable instance : FloatOps (Tracked M) where
  add := add
  sub := sub
  mul := mul
  div := div
  neg := neg
  lt a b := a.machine < b.machine
  le a b := a.machine ≤ b.machine
  beq a b := decide (a.machine = b.machine)
  default := input 0
  ofLiteral q := literal q
  ofReal r := literal r
  sqrt := root
  decLt a b := Real.decidableLT a.machine b.machine
  decLe a b := Real.decidableLE a.machine b.machine

@[simp] theorem add_def (a b : Tracked M) : a + b = add a b := rfl
@[simp] theorem sub_def (a b : Tracked M) : a - b = sub a b := rfl
@[simp] theorem mul_def (a b : Tracked M) : a * b = mul a b := rfl
@[simp] theorem div_def (a b : Tracked M) : a / b = div a b := rfl
@[simp] theorem neg_def (a : Tracked M) : -a = neg a := rfl
@[simp] theorem sqrt_def (a : Tracked M) : FloatOps.sqrt a = root a := rfl
@[simp] theorem ofLiteral_def (q : ℚ) : (FloatOps.ofLiteral q : Tracked M) = literal q := rfl
@[simp] theorem lt_machine (a b : Tracked M) : (a < b) = (a.machine < b.machine) := rfl
@[simp] theorem le_machine (a b : Tracked M) : (a ≤ b) = (a.machine ≤ b.machine) := rfl

@[simp] theorem decide_lt (a b : Tracked M) : decide (a < b) = decide (a.machine < b.machine) := rfl
@[simp] theorem decide_le (a b : Tracked M) : decide (a ≤ b) = decide (a.machine ≤ b.machine) := rfl

theorem valid_input (x : ℝ) : Valid (input (M := M) x) := by simp [Valid]

theorem valid_ofLiteral (q : ℚ) : Valid (FloatOps.ofLiteral q : Tracked M) := by
  intro _; simp only [ofLiteral_def, literal]
  exact ⟨le_rfl, le_rfl, by simp, M.bound q⟩

theorem valid_add {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a + b) := by
  intro h
  simp only [add_def, add, Bool.and_eq_true] at h ⊢
  obtain ⟨sa, la, ka, ea⟩ := ha h.1
  obtain ⟨sb, lb, kb, eb⟩ := hb h.2
  have hx : |a.exact + b.exact| ≤ a.size + b.size := (abs_add_le _ _).trans (add_le_add sa sb)
  refine ⟨hx, add_le_add la lb, fun hk => by rw [ka hk.1, kb hk.2], round_step ?_ hx⟩
  calc _ = |(a.machine - a.exact) + (b.machine - b.exact)| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ea eb)

theorem valid_sub {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a - b) := by
  intro h
  simp only [sub_def, sub, Bool.and_eq_true] at h ⊢
  obtain ⟨sa, la, ka, ea⟩ := ha h.1
  obtain ⟨sb, lb, kb, eb⟩ := hb h.2
  have hx : |a.exact - b.exact| ≤ a.size + b.size := (abs_sub _ _).trans (add_le_add sa sb)
  refine ⟨hx, ?_, fun hk => by simp [hk.2, ka hk.1, kb hk.2], round_step ?_ hx⟩
  · split
    · rename_i hk; rw [kb hk]; linarith
    · linarith [le_abs_self b.exact]
  · calc _ = |(a.machine - a.exact) - (b.machine - b.exact)| := by ring_nf
      _ ≤ _ := (abs_sub _ _).trans (add_le_add ea eb)

theorem valid_neg {a : Tracked M} (ha : Valid a) : Valid (-a) := by
  intro h
  simp only [neg_def, neg] at h ⊢
  obtain ⟨sa, la, ka, ea⟩ := ha h
  refine ⟨by rwa [abs_neg], ?_, fun hk => by simp [hk, ka hk], ?_⟩
  · split
    · rename_i hk; rw [ka hk]
    · linarith [le_abs_self a.exact]
  · rw [show -a.machine - -a.exact = -(a.machine - a.exact) by ring, abs_neg]; exact ea

theorem valid_mul {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a * b) := by
  intro h
  simp only [mul_def, mul, Bool.and_eq_true] at h ⊢
  obtain ⟨sa, la, ka, ea⟩ := ha h.1
  obtain ⟨sb, lb, kb, eb⟩ := hb h.2
  have hea : 0 ≤ a.error := (abs_nonneg _).trans ea
  have hsa : 0 ≤ a.size := (abs_nonneg _).trans sa
  have hsb : 0 ≤ b.size := (abs_nonneg _).trans sb
  have hx : |a.exact * b.exact| ≤ a.size * b.size := by
    rw [abs_mul]; exact mul_le_mul sa sb (abs_nonneg _) hsa
  refine ⟨hx, ?_, fun hk => by simp [hk.1, hk.2, ka hk.1, kb hk.2], round_step ?_ hx⟩
  · split
    · rename_i hk; rw [ka hk.1, kb hk.2]
    · linarith [neg_abs_le (a.exact * b.exact)]
  · have e : a.machine * b.machine - a.exact * b.exact
        = a.exact * (b.machine - b.exact) + b.exact * (a.machine - a.exact)
          + (a.machine - a.exact) * (b.machine - b.exact) := by ring
    rw [e]
    refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans ?_) ?_)
    · rw [abs_mul, abs_mul]
      exact add_le_add (mul_le_mul sa eb (abs_nonneg _) hsa) (mul_le_mul sb ea (abs_nonneg _) hsb)
    · rw [abs_mul]; exact mul_le_mul ea eb (abs_nonneg _) hea

theorem valid_div {a b : Tracked M} (ha : Valid a) (hb : Valid b) : Valid (a / b) := by
  intro h
  simp only [div_def, div, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  obtain ⟨sa, la, ka, ea⟩ := ha h1
  obtain ⟨sb, lb, kb, eb⟩ := hb h2
  have heb : 0 ≤ b.error := (abs_nonneg _).trans eb
  have hea : 0 ≤ a.error := (abs_nonneg _).trans ea
  have hsa : 0 ≤ a.size := (abs_nonneg _).trans sa
  have hsb : 0 ≤ b.size := (abs_nonneg _).trans sb
  have hl : 0 < b.low := by linarith
  have hxb : 0 < b.exact := by linarith
  have hmb : b.low - b.error ≤ b.machine := by linarith [neg_abs_le (b.machine - b.exact)]
  have hmb' : 0 < b.machine := by linarith
  have hx : |a.exact / b.exact| ≤ a.size / b.low := by
    rw [abs_div, abs_of_pos hxb]
    calc |a.exact| / b.exact ≤ a.size / b.exact := div_le_div_of_nonneg_right sa hxb.le
      _ ≤ _ := div_le_div_of_nonneg_left hsa hl lb
  refine ⟨hx, ?_, fun hk => by simp [hk.1, hk.2, ka hk.1, kb hk.2], round_step ?_ hx⟩
  · split
    · rename_i hk; rw [ka hk.1, kb hk.2]
    · linarith [neg_abs_le (a.exact / b.exact)]
  · have e : a.machine / b.machine - a.exact / b.exact
        = ((a.machine - a.exact) * b.exact - a.exact * (b.machine - b.exact)) / (b.machine * b.exact) := by
      field_simp; ring
    rw [e, abs_div, abs_of_pos (mul_pos hmb' hxb)]
    have hn : |(a.machine - a.exact) * b.exact - a.exact * (b.machine - b.exact)|
        ≤ b.size * a.error + a.size * b.error := by
      refine (abs_sub _ _).trans (add_le_add ?_ ?_)
      · rw [abs_mul, mul_comm]; exact mul_le_mul sb ea (abs_nonneg _) hsb
      · rw [abs_mul]; exact mul_le_mul sa eb (abs_nonneg _) hsa
    have hd : (b.low - b.error) * b.low ≤ b.machine * b.exact :=
      mul_le_mul hmb lb hl.le hmb'.le
    exact div_le_div₀ (by positivity) hn (mul_pos (by linarith) hl) hd

theorem valid_sqrt {a : Tracked M} (ha : Valid a) : Valid (FloatOps.sqrt a) := by
  intro h
  simp only [sqrt_def, root, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  obtain ⟨sa, la, ka, ea⟩ := ha h1
  have hea : 0 ≤ a.error := (abs_nonneg _).trans ea
  have hl : 0 < a.low := by linarith
  have hxa : 0 < a.exact := by linarith
  have hma : 0 < a.machine := by linarith [neg_abs_le (a.machine - a.exact)]
  have hx : |Real.sqrt a.exact| ≤ Real.sqrt a.size := by
    rw [abs_of_nonneg (Real.sqrt_nonneg _)]; exact Real.sqrt_le_sqrt (le_trans (le_abs_self _) sa)
  refine ⟨hx, Real.sqrt_le_sqrt la, fun hk => by rw [ka hk], round_step ?_ hx⟩
  have hsx : 0 ≤ Real.sqrt a.exact := Real.sqrt_nonneg _
  have hprod : |Real.sqrt a.machine - Real.sqrt a.exact| * (Real.sqrt a.machine + Real.sqrt a.exact)
      = |a.machine - a.exact| := by
    have hpos : 0 < Real.sqrt a.machine + Real.sqrt a.exact :=
      add_pos_of_pos_of_nonneg (Real.sqrt_pos.mpr hma) hsx
    have hd : (Real.sqrt a.machine - Real.sqrt a.exact) * (Real.sqrt a.machine + Real.sqrt a.exact)
        = a.machine - a.exact := by
      nlinarith [Real.sq_sqrt hma.le, Real.sq_sqrt hxa.le]
    rw [← hd, abs_mul, abs_of_pos hpos]
  have hd := abs_nonneg (Real.sqrt a.machine - Real.sqrt a.exact)
  have h1 : |Real.sqrt a.machine - Real.sqrt a.exact| * Real.sqrt a.exact ≤ a.error := by
    nlinarith [Real.sqrt_nonneg a.machine]
  have hss : Real.sqrt a.exact ≤ Real.sqrt a.size := Real.sqrt_le_sqrt (le_trans (le_abs_self _) sa)
  have h2 : |Real.sqrt a.machine - Real.sqrt a.exact| * a.low ≤ a.error * Real.sqrt a.size := by
    calc |Real.sqrt a.machine - Real.sqrt a.exact| * a.low
        ≤ |Real.sqrt a.machine - Real.sqrt a.exact| * a.exact := mul_le_mul_of_nonneg_left la hd
      _ = |Real.sqrt a.machine - Real.sqrt a.exact| * Real.sqrt a.exact * Real.sqrt a.exact := by
          rw [mul_assoc, Real.mul_self_sqrt hxa.le]
      _ ≤ a.error * Real.sqrt a.exact := mul_le_mul_of_nonneg_right h1 hsx
      _ ≤ _ := mul_le_mul_of_nonneg_left hss hea
  rw [div_mul_eq_mul_div, le_div_iff₀ hl]
  exact h2

theorem valid_ite {c : Prop} [Decidable c] {a b : Tracked M} (ha : Valid a) (hb : Valid b) :
    Valid (if c then a else b) := by split <;> assumption

/-- The bound a valid run gives: machine and exact results differ by at most its error. -/
theorem error_bound {t : Tracked M} (h : Valid t) (hb : t.bounded = true) :
    |t.machine - t.exact| ≤ t.error := (h hb).2.2.2

end Tracked

@[simp] theorem Machine.value_add {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a + b).value = M.round (a.value + b.value) := rfl
@[simp] theorem Machine.value_sub {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a - b).value = M.round (a.value - b.value) := rfl
@[simp] theorem Machine.value_mul {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a * b).value = M.round (a.value * b.value) := rfl
@[simp] theorem Machine.value_neg {u : ℝ} {M : RoundingModel u} (a : Machine M) : (-a).value = -a.value := rfl
@[simp] theorem Machine.value_div {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    (a / b).value = M.round (a.value / b.value) := rfl
@[simp] theorem Machine.value_sqrt {u : ℝ} {M : RoundingModel u} (a : Machine M) :
    (FloatOps.sqrt a).value = M.round (Real.sqrt a.value) := rfl
@[simp] theorem Machine.value_literal {u : ℝ} {M : RoundingModel u} (q : ℚ) :
    (FloatOps.ofLiteral q : Machine M).value = M.round q := rfl
@[simp] theorem Machine.decide_lt {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    decide (a < b) = decide (a.value < b.value) := rfl
@[simp] theorem Machine.decide_le {u : ℝ} {M : RoundingModel u} (a b : Machine M) :
    decide (a ≤ b) = decide (a.value ≤ b.value) := rfl
@[simp] theorem Machine.lt_value {u : ℝ} {M : RoundingModel u} (a b : Machine M) : (a < b) = (a.value < b.value) := rfl
@[simp] theorem Machine.le_value {u : ℝ} {M : RoundingModel u} (a b : Machine M) : (a ≤ b) = (a.value ≤ b.value) := rfl

end Kern
