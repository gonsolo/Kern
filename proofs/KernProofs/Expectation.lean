-- Lemmas for Kern's expectation proofs: unfolding E, and integrals of thresholds of a uniform draw.
import KernProofs.Prog
open MeasureTheory ENNReal Set

namespace KernProofs

@[simp] theorem E_pure {β : Type} (b : β) (f : β → ℝ≥0∞) : (Prog.pure (α := ℝ) b).E f = f b := rfl

@[simp] theorem E_uniform {β : Type} (k : ℝ → Prog ℝ β) (f : β → ℝ≥0∞) :
    (Prog.uniform k).E f = ∫⁻ u, (k u).E f ∂μ01 := rfl

theorem measure_below {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) : μ01 (Iio s) = ENNReal.ofReal s := by
  rw [μ01, Measure.restrict_apply measurableSet_Iio]
  have : Iio s ∩ Icc 0 1 = Ico 0 s := by
    ext u; simp only [mem_inter_iff, mem_Iio, mem_Icc, mem_Ico]
    constructor
    · rintro ⟨a, b, -⟩; exact ⟨b, a⟩
    · rintro ⟨a, b⟩; exact ⟨b, a, b.le.trans h1⟩
  rw [this, Real.volume_Ico, sub_zero]

/-- A uniform draw below a threshold: the expected value of `if u < s then a else 0`. -/
theorem lintegral_below {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) (a : ℝ≥0∞) :
    ∫⁻ u, (if u < s then a else 0) ∂μ01 = ENNReal.ofReal s * a := by
  have : (fun u : ℝ => if u < s then a else 0) = Set.indicator (Iio s) (fun _ => a) := by
    ext u; simp [Set.indicator]
  rw [this, lintegral_indicator_const measurableSet_Iio, measure_below h0 h1, mul_comm]

end KernProofs
