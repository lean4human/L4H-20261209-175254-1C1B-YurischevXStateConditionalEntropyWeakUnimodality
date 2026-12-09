import Mathlib

open scoped BigOperators

/-- Finite Shannon entropy in nats, using the zero-term convention of negMulLog. -/
noncomputable def YurischevXState.shannonEntropy {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ :=
  ∑ i, Real.negMulLog (p i)

/-- Binary Shannon entropy in bits. -/
noncomputable def YurischevXState.h2 (a b : ℝ) : ℝ :=
  YurischevXState.shannonEntropy ![a, b] / Real.log 2

/-- Quaternary Shannon entropy in bits. -/
noncomputable def YurischevXState.h4 (a b c d : ℝ) : ℝ :=
  YurischevXState.shannonEntropy ![a, b, c, d] / Real.log 2

noncomputable def YurischevXState.wParam (p₃ p₄ : ℝ) : ℝ := (|p₃ + p₄| + |p₃ - p₄|) / 4

noncomputable def YurischevXState.r1 (x p₁ p₃ p₄ p₅ : ℝ) : ℝ :=
  (p₁ + p₅ * x) ^ 2 + 4 * YurischevXState.wParam p₃ p₄ ^ 2 * (1 - x ^ 2)

noncomputable def YurischevXState.r2 (x p₁ p₃ p₄ p₅ : ℝ) : ℝ :=
  (p₁ - p₅ * x) ^ 2 + 4 * YurischevXState.wParam p₃ p₄ ^ 2 * (1 - x ^ 2)

/-- The conditional entropy in equation (A1). -/
noncomputable def YurischevXState.f1 (x p₁ p₂ p₃ p₄ p₅ : ℝ) : ℝ :=
  -YurischevXState.h2 ((1 + p₂ * x) / 2) ((1 - p₂ * x) / 2) +
    YurischevXState.h4
      ((1 + p₂ * x + √(YurischevXState.r1 x p₁ p₃ p₄ p₅)) / 4)
      ((1 + p₂ * x - √(YurischevXState.r1 x p₁ p₃ p₄ p₅)) / 4)
      ((1 - p₂ * x + √(YurischevXState.r2 x p₁ p₃ p₄ p₅)) / 4)
      ((1 - p₂ * x - √(YurischevXState.r2 x p₁ p₃ p₄ p₅)) / 4)

/-- The two binary and four quaternary Shannon arguments are nonnegative at x. -/
def YurischevXState.ArgsNonneg (x p₁ p₂ p₃ p₄ p₅ : ℝ) : Prop :=
  0 ≤ (1 + p₂ * x) / 2 ∧ 0 ≤ (1 - p₂ * x) / 2 ∧
    0 ≤ (1 + p₂ * x + √(YurischevXState.r1 x p₁ p₃ p₄ p₅)) / 4 ∧
    0 ≤ (1 + p₂ * x - √(YurischevXState.r1 x p₁ p₃ p₄ p₅)) / 4 ∧
    0 ≤ (1 - p₂ * x + √(YurischevXState.r2 x p₁ p₃ p₄ p₅)) / 4 ∧
    0 ≤ (1 - p₂ * x - √(YurischevXState.r2 x p₁ p₃ p₄ p₅)) / 4

/-- Weak unimodality in the maximum or minimum form on a closed interval. -/
def YurischevXState.WeaklyUnimodal (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ xm ∈ Set.Icc a b,
    (MonotoneOn f (Set.Icc a xm) ∧ AntitoneOn f (Set.Icc xm b)) ∨
      (AntitoneOn f (Set.Icc a xm) ∧ MonotoneOn f (Set.Icc xm b))

/-- The weak unimodality hypothesis for f₁ in Yurischev's Introduction and Appendix. -/
def wishpool_target_prop : Prop :=
  ∀ p₁ p₂ p₃ p₄ p₅ : ℝ,
    (∀ x ∈ Set.Icc (0 : ℝ) 1, YurischevXState.ArgsNonneg x p₁ p₂ p₃ p₄ p₅) →
      YurischevXState.WeaklyUnimodal (fun x => YurischevXState.f1 x p₁ p₂ p₃ p₄ p₅) 0 1
