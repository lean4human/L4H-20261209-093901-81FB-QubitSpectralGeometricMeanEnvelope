import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

open Matrix
open scoped ComplexOrder MatrixOrder

/-- Real spectral powers, used here on positive definite matrices. -/
noncomputable def itemSixMatrixPower (X : Matrix (Fin 2) (Fin 2) ℂ) (p : ℝ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  cfc (fun t : ℝ => t ^ p) X

/-- The ordinary geometric mean of the two matrices. -/
noncomputable def itemSixGeometricMean (X Y : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  itemSixMatrixPower X (1 / 2) *
    itemSixMatrixPower (itemSixMatrixPower X (-1 / 2) * Y * itemSixMatrixPower X (-1 / 2))
      (1 / 2) *
    itemSixMatrixPower X (1 / 2)

/-- The spectral geometric mean `A ♮ B` from Section 5.11. -/
noncomputable def itemSixSpectralMean (A B : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  let S := itemSixMatrixPower (itemSixGeometricMean A⁻¹ B) (1 / 2)
  S * A * S

/-- The Michelson contrast of a positive definite density. -/
noncomputable def itemSixContrast (ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (sSup (spectrum ℝ ρ) - sInf (spectrum ℝ ρ)) /
    (sSup (spectrum ℝ ρ) + sInf (spectrum ℝ ρ))

/-- The real trace of `ρ * X`, with the ordinary unnormalized trace. -/
noncomputable def itemSixTrace (ρ X : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (ρ * X).trace.re

/-- The supremum of the relative violation at a fixed positive definite density. -/
noncomputable def itemSixViolation (ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  sSup {q : ℝ | ∃ (A B : Matrix (Fin 2) (Fin 2) ℂ), A.PosDef ∧ B.PosDef ∧
    q = ((itemSixTrace ρ (itemSixSpectralMean A B)) -
      Real.sqrt (itemSixTrace ρ A * itemSixTrace ρ B)) /
      Real.sqrt (itemSixTrace ρ A * itemSixTrace ρ B)}

/-- The outer supremum over positive definite densities at contrast `δ`. -/
noncomputable def itemSixEnvelope (δ : ℝ) : ℝ :=
  sSup {q : ℝ | ∃ (ρ : Matrix (Fin 2) (Fin 2) ℂ), ρ.PosDef ∧
    itemSixContrast ρ = δ ∧ q = itemSixViolation ρ}

/-- Abed–Nikolaeva–Novikov, Conjecture 11.1, item 6. -/
def wishpool_target_prop : Prop :=
  ∀ (δ : ℝ), 0 ≤ δ → δ < 1 → itemSixEnvelope δ = 1 / Real.sqrt (1 - δ ^ 2) - 1
