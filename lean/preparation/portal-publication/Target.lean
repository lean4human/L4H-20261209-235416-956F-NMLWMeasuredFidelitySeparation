import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

open scoped CStarAlgebra in
/-- Positive, trace-one complex matrices. -/
noncomputable def NMLWMeasuredFidelity.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A finite family of positive effects summing to the identity. -/
def NMLWMeasuredFidelity.IsPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ x, (M x).PosSemidef) ∧ ∑ x, M x = 1

open Classical Matrix in
/-- The trace norm, expressed as the trace of the positive square root of A†A. -/
noncomputable def NMLWMeasuredFidelity.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

open NMLWMeasuredFidelity

/-- Root Uhlmann fidelity, as in Proposition 3.1. -/
noncomputable def NMLWMeasuredFidelity.uhlmann {n : Type*} [Fintype n] [DecidableEq n]
    (ρ σ : Matrix n n ℂ) : ℝ :=
  traceNorm (CFC.sqrt ρ * CFC.sqrt σ)

/-- Equation (5.13), summed over unordered pairs. -/
noncomputable def NMLWMeasuredFidelity.FU {d r : ℕ} (ρ : Fin r → DensityState (Fin d)) : ℝ :=
  2 / (r * (r - 1)) * ∑ i, ∑ j ∈ Finset.Ioi i,
    uhlmann (CStarMatrix.ofMatrix.symm (ρ i).val) (CStarMatrix.ofMatrix.symm (ρ j).val)

/-- Definition 5.40, with a single infimum over all sizes and their POVMs. -/
noncomputable def NMLWMeasuredFidelity.FM {d r : ℕ} (ρ : Fin r → DensityState (Fin d)) : ℝ :=
  2 / (r * (r - 1)) * ⨅ Λ : (Σ m : ℕ, {M : Fin m → Matrix (Fin d) (Fin d) ℂ // IsPOVM M}),
    ∑ i, ∑ j ∈ Finset.Ioi i,
      uhlmann
        (Matrix.diagonal (fun x => Matrix.trace (Λ.2.val x * CStarMatrix.ofMatrix.symm (ρ i).val)))
        (Matrix.diagonal (fun x => Matrix.trace (Λ.2.val x * CStarMatrix.ofMatrix.symm (ρ j).val)))

/-- The affirmative proposition in Remark 5.45. -/
def wishpool_target_prop : Prop :=
  ∃ (d r : ℕ) (ρ : Fin r → DensityState (Fin d)), FU ρ < FM ρ
