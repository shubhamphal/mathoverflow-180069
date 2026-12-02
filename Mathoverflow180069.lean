module

public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.Localization.AtPrime.Basic
public import Mathlib.RingTheory.MvPowerSeries.Equiv
public import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
public import Mathlib.RingTheory.MvPowerSeries.Substitution
public import Mathlib.RingTheory.Polynomial.UniqueFactorization
public import Mathlib.RingTheory.PowerSeries.WeierstrassPreparation
public import Mathlib.SetTheory.Cardinal.Finite
import Mathoverflow180069.Proof

@[expose] public section

namespace Mathoverflow180069

/-- Affirmative resolution of MathOverflow 180069: finiteness equivalence and cardinality
inequality for quotients of `Z_p[[T_1, ..., T_d]] / (g^n)` and its faithful ideals by monic
coordinate polynomials. -/
theorem mathoverflow_180069
    (p d : ℕ) [Fact p.Prime] (g : MvPowerSeries (Fin d) (PadicInt p)) (hg : Irreducible g)
    (n : ℕ) (hn : 0 < n) (C : Ideal (MvPowerSeries (Fin d) (PadicInt p))) (hpow : g ^ n ∈ C)
    (hcop : ∃ a ∈ C, ∃ b ∈ C, IsRelPrime a b)
    (f : Fin d → Polynomial (PadicInt p)) (hmonic : ∀ i, (f i).Monic) :
    let K : Ideal (MvPowerSeries (Fin d) (PadicInt p)) := Ideal.span {g ^ n}
    let E := MvPowerSeries (Fin d) (PadicInt p) ⧸ K
    let π := Ideal.Quotient.mk K
    let A : Ideal E := C.map π
    let I : Ideal E := Ideal.span (Set.range fun i : Fin d =>
      π ((f i).eval₂ MvPowerSeries.C (MvPowerSeries.X i)))
    let QA := A ⧸ (I • (⊤ : Submodule E A))
    (Finite (E ⧸ I) ↔ Finite QA) ∧ (Finite (E ⧸ I) → Nat.card (E ⧸ I) ≤ Nat.card QA) := by
  obtain ⟨hiff, hdvd⟩ := mathoverflow_180069_dvd_aux p d g hg n hn C hpow hcop f hmonic
  refine ⟨hiff, fun hfin => ?_⟩
  have := hiff.mp hfin
  exact Nat.le_of_dvd Nat.card_pos (hdvd hfin)

/-- Exact divisibility strengthening of MathOverflow 180069: `E / I` is finite iff `A / (I * A)`
is finite, and when finite `Nat.card (E / I)` divides `Nat.card (A / (I * A))`. -/
theorem mathoverflow_180069_dvd
    (p d : ℕ) [Fact p.Prime] (g : MvPowerSeries (Fin d) (PadicInt p)) (hg : Irreducible g)
    (n : ℕ) (hn : 0 < n) (C : Ideal (MvPowerSeries (Fin d) (PadicInt p))) (hpow : g ^ n ∈ C)
    (hcop : ∃ a ∈ C, ∃ b ∈ C, IsRelPrime a b)
    (f : Fin d → Polynomial (PadicInt p)) (hmonic : ∀ i, (f i).Monic) :
    let K : Ideal (MvPowerSeries (Fin d) (PadicInt p)) := Ideal.span {g ^ n}
    let E := MvPowerSeries (Fin d) (PadicInt p) ⧸ K
    let π := Ideal.Quotient.mk K
    let A : Ideal E := C.map π
    let I : Ideal E := Ideal.span (Set.range fun i : Fin d =>
      π ((f i).eval₂ MvPowerSeries.C (MvPowerSeries.X i)))
    let QA := A ⧸ (I • (⊤ : Submodule E A))
    (Finite (E ⧸ I) ↔ Finite QA) ∧ (Finite (E ⧸ I) → Nat.card (E ⧸ I) ∣ Nat.card QA) := mathoverflow_180069_dvd_aux p d g hg n hn C hpow hcop f hmonic

end Mathoverflow180069

end
