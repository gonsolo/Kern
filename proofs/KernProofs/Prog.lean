-- From the mis-lean project (Prob/Prog.lean): programs that draw uniform numbers, and expectation.
import Mathlib
open MeasureTheory ENNReal Set

namespace KernProofs

inductive Prog (α β : Type) : Type
  | pure : β → Prog α β
  | uniform : (α → Prog α β) → Prog α β

def Prog.bind {α β γ : Type} : Prog α β → (β → Prog α γ) → Prog α γ
  | .pure b, g => g b
  | .uniform k, g => .uniform fun u => (k u).bind g

noncomputable def μ01 : Measure ℝ := volume.restrict (Icc (0:ℝ) 1)
instance : IsProbabilityMeasure μ01 := ⟨by simp [μ01]⟩

noncomputable def Prog.E {β : Type} : Prog ℝ β → (β → ℝ≥0∞) → ℝ≥0∞
  | .pure b, f => f b
  | .uniform k, f => ∫⁻ u, (k u).E f ∂μ01

theorem E_bind {β γ : Type} (p : Prog ℝ β) (g : β → Prog ℝ γ) (f : γ → ℝ≥0∞) :
    (p.bind g).E f = p.E fun b => (g b).E f := by
  induction p with
  | pure b => rfl
  | uniform k ih => simp only [Prog.bind, Prog.E, ih]

def MF {γ β : Type} [MeasurableSpace γ] [MeasurableSpace β] (k : γ → Prog ℝ β) : Prop :=
  ∀ f : γ → β → ℝ≥0∞, Measurable (Function.uncurry f) → Measurable fun c => (k c).E (f c)

theorem MF.pure {γ β : Type} [MeasurableSpace γ] [MeasurableSpace β] (h : γ → β)
    (hh : Measurable h) : MF fun c => Prog.pure (α := ℝ) (h c) :=
  fun f hf => hf.comp (measurable_id.prodMk hh)

theorem MF.uniform {γ β : Type} [MeasurableSpace γ] [MeasurableSpace β] (k : γ → ℝ → Prog ℝ β)
    (hk : MF fun p : γ × ℝ => k p.1 p.2) : MF fun c => Prog.uniform (k c) := by
  intro f hf
  have := hk (fun p b => f p.1 b) (hf.comp (measurable_fst.comp measurable_fst |>.prodMk measurable_snd))
  exact this.lintegral_prod_right' (ν := μ01)

theorem MF.bind {γ β δ : Type} [MeasurableSpace γ] [MeasurableSpace β] [MeasurableSpace δ]
    (k : γ → Prog ℝ β) (g : γ → β → Prog ℝ δ) (hk : MF k)
    (hg : MF fun p : γ × β => g p.1 p.2) : MF fun c => (k c).bind (g c) := by
  intro f hf
  simp only [E_bind]
  refine hk (fun c b => (g c b).E (f c)) ?_
  exact hg (fun p d => f p.1 d) (hf.comp (measurable_fst.comp measurable_fst |>.prodMk measurable_snd))

end KernProofs
