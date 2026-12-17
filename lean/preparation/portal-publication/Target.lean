import Mathlib

open Filter

noncomputable def triangleFreeMaxChromatic (n : ℕ) : ℕ :=
  sSup {k | ∃ G : SimpleGraph (Fin n), G.CliqueFree 3 ∧ G.chromaticNumber = k}

def wishpool_target_prop : Prop :=
  ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop,
    (triangleFreeMaxChromatic n : ℝ) ≤
      (Real.sqrt 2 + ε) * Real.sqrt ((n : ℝ) / Real.log (n : ℝ))
