module

public import GUCore.Foundations.RaritaCounts
public import GUCore.Foundations.SpinorCounts

@[expose] public section

/-! A4: dimension checks for (11.3), not particle counts. AUD-001. -/

namespace GUCore.SteelmanAudit

open GUCore.Spin77Branching

/-- The arithmetic 832 = 192 + 576 + 64. -/
theorem gu_rarita_schwinger_832_split :
    let sU := weylDimEven 2
    let sV := weylDimEven 5
    let rSpin32 := 2 * (raritaDim 4 sU * sV)
    let rExotic := 2 * (sU * raritaDim 10 sV)
    let secondCopy := 2 * (sU * sV)
    14 * weylDimEven 7 = weylDimEven 7 + raritaDim 14 (weylDimEven 7) ∧
    raritaDim 14 (weylDimEven 7) = 2 * raritaDim (4 + 10) (sU * sV) ∧
    rSpin32 = 192 ∧
    rExotic = 576 ∧
    secondCopy = weylDimEven 7 ∧
    raritaDim 14 (weylDimEven 7) = rSpin32 + rExotic + secondCopy ∧
    rSpin32 + rExotic + secondCopy = 832 := by
  dsimp only
  have hChiral := rarita_schwinger_direct_sum_dim 4 10 (weylDimEven 2) (weylDimEven 5) (by omega) (by omega)
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  have hDouble : raritaDim 14 (weylDimEven 7) = 2 * raritaDim (4 + 10) (weylDimEven 2 * weylDimEven 5) := by
    decide
  rw [hDouble, hChiral]
  omega

/-- Assigned counts only. The historical theorem name does not imply vector-like couplings. -/
theorem gu_two_plus_one_exotic_and_vectorlike :
    let nuL : Nat := weylDimEven 5
    let nuR : Nat := weylDimEven 5
    let zeta2L : Nat := weylDimEven 5
    let zeta2R : Nat := weylDimEven 5
    let spin10Rarita : Nat := raritaDim 10 (weylDimEven 5)
    let rSpin32 : Nat := 2 * (raritaDim 4 (weylDimEven 2) * weylDimEven 5)
    let rExotic : Nat := 2 * (weylDimEven 2 * spin10Rarita)
    ((nuL + zeta2L : Nat) : Int) - ((nuR + zeta2R : Nat) : Int) = 0 ∧
    (nuL + zeta2L) * weylDimEven 2 + (nuR + zeta2R) * weylDimEven 2 = 2 * weylDimEven 7 ∧
    spin10Rarita = 144 ∧
    spin10Rarita ≠ weylDimEven 5 ∧
    rExotic = 576 ∧
    rExotic = spin10Rarita * weylDimEven 2 + spin10Rarita * weylDimEven 2 ∧
    rSpin32 = 192 := by
  decide

end GUCore.SteelmanAudit

end
