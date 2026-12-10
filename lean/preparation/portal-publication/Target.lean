import Mathlib.RingTheory.PowerSeries.Inverse

open PowerSeries

/-- Degree-m coefficient of OEIS A380680, using formula (2).
A summand indexed by n > m starts in degree n² and cannot contribute. -/
noncomputable def hannaA380680Coefficient (m : ℕ) : ℚ :=
  coeff m (1 + 2 * ∑ n ∈ Finset.Icc 1 m,
    (X : ℚ⟦X⟧) ^ (n ^ 2) * (2 - X ^ n) ^ n * ((1 - 2 * X ^ n) ^ n)⁻¹)

/-- Hanna's original pair of congruence requirements for positive indices. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → ∃ z : ℤ, (z : ℚ) = hannaA380680Coefficient n ∧
    ((z % 4 = 2 ↔ IsSquare n) ∧ (¬ IsSquare n → (4 : ℤ) ∣ z))
