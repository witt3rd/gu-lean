module

public import GUCore.Foundations.SpinorCounts
public import GUCore.Sources.Weinstein2021.FermionTable

@[expose] public section

/-! A2: dimension checks under supplied assignments. See AUD-001. -/

namespace GUCore.Spin77Branching

/-- **(A2.1, Kinematic)** For `d = 14` (`k = 7`), `dim(Dirac) = 128` and `dim(S^+) = dim(S^-) = 64`.
    For `Spin(10)` (`k = 5`), `dim(S^+) = 16`; for `Spin(4)` (`k = 2`), `dim(S^+) = 2`. -/
theorem spin14_weyl_dim_eq_64 :
    diracDimEven 7 = 128 ∧
    weylDimEven 7 = 64 ∧
    weylDimEven 5 = 16 ∧
    weylDimEven 2 = 2 := by
  decide

/-- The proposed branching is dimensionally consistent; no representation equivalence is proved. -/
theorem spin14_to_spin10_spin4_branching :
    weylDimEven 7 = weylDimEven 5 * weylDimEven 2 + weylDimEven 5 * weylDimEven 2 := by
  decide

/-- Total multiplicity and the linear and cubic traces of the supplied list. -/
theorem so10_16_sm_decomposition :
    totalStates smGen16 = 16 ∧
    traceY smGen16 = 0 ∧
    traceY3 smGen16 = 0 := by
  decide

/-- Equal assigned multiplicities and a dimension bound, not mirror doubling. -/
theorem single_weyl_64_not_three_generations :
    let nL : Nat := weylDimEven 5
    let nR : Nat := weylDimEven 5
    let sm3Gens : Nat := 3 * weylDimEven 5
    (nL : Int) - (nR : Int) = 0 ∧
    nL * weylDimEven 2 + nR * weylDimEven 2 = weylDimEven 7 ∧
    nL < sm3Gens ∧
    weylDimEven 7 < sm3Gens * weylDimEven 2 := by
  decide

/-- A2 arithmetic checks, not a light-particle spectrum. -/
theorem spin77_branching_capstone :
    (∀ k : Nat, 1 ≤ k → diracDimEven k = weylDimEven k + weylDimEven k) ∧
    (diracDimEven 7 = 128 ∧ weylDimEven 7 = 64 ∧ weylDimEven 5 = 16 ∧ weylDimEven 2 = 2) ∧
    (weylDimEven 7 = weylDimEven 5 * weylDimEven 2 + weylDimEven 5 * weylDimEven 2) ∧
    (totalStates smGen16 = 16 ∧ traceY smGen16 = 0 ∧ traceY3 smGen16 = 0) ∧
    (((weylDimEven 5 : Int) - (weylDimEven 5 : Int) = 0) ∧
     weylDimEven 5 < 3 * weylDimEven 5 ∧
     weylDimEven 7 < (3 * weylDimEven 5) * weylDimEven 2) :=
  ⟨dirac_eq_two_weyl,
   spin14_weyl_dim_eq_64,
   spin14_to_spin10_spin4_branching,
   so10_16_sm_decomposition,
   ⟨by decide, by decide, by decide⟩⟩

end GUCore.Spin77Branching

end
