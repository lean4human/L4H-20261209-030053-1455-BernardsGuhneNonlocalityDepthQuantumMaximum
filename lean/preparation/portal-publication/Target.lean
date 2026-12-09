import Mathlib.Analysis.Matrix.PosDef
import Mathlib.InformationTheory.Hamming

open scoped BigOperators ComplexOrder

/-- The observable associated with a two-outcome measurement with outputs ±1. -/
def BernardsGuhne.IsBinaryObservable {d : ℕ} (M : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  M.IsHermitian ∧ (1 - M).PosSemidef ∧ (1 + M).PosSemidef

/-- The coefficient of a setting string with `weight` occurrences of setting 2. -/
def BernardsGuhne.coefficient (weight : ℕ) : ℤ :=
  (weight : ℤ) * (-1 : ℤ) ^ (1 + (weight + 1) / 2)

/-- The Bell operator of Eq. (28), with `false` for setting 1 and `true` for setting 2. -/
noncomputable def BernardsGuhne.bellOperator (n : ℕ) {d : Fin n → ℕ}
    (A : ∀ j : Fin n, Bool → Matrix (Fin (d j)) (Fin (d j)) ℂ) :
    Matrix (∀ j, Fin (d j)) (∀ j, Fin (d j)) ℂ :=
  ∑ x : Fin n → Bool,
    (BernardsGuhne.coefficient (hammingDist x (fun _ => false)) : ℂ) •
      (fun (a b : ∀ j, Fin (d j)) => ∏ j, A j (x j) (a j) (b j))

/-- The greatest quantum value of Eq. (28), including attainment, for every `n ≥ 3`. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → IsGreatest
    {v : ℝ | ∃ (d : Fin n → ℕ)
      (A : ∀ j : Fin n, Bool → Matrix (Fin (d j)) (Fin (d j)) ℂ)
      (ρ : Matrix (∀ j, Fin (d j)) (∀ j, Fin (d j)) ℂ),
      (∀ j s, BernardsGuhne.IsBinaryObservable (A j s)) ∧
      (ρ.PosSemidef ∧ Matrix.trace ρ = 1) ∧
      v = (Matrix.trace (ρ * BernardsGuhne.bellOperator n A)).re}
    (Real.sqrt 2 * n * 2 ^ (n - 2))
