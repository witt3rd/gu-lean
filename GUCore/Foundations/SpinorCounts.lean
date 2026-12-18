module

@[expose] public section

/-! Dimension and weighted trace arithmetic. -/

namespace GUCore.Spin77Branching

/-- Complex dimension of the Dirac spinor in even dimension `d = 2k`: `2^k`. -/
def diracDimEven (k : Nat) : Nat := 2 ^ k

/-- Complex dimension of each Weyl half-spinor `S^+` or `S^-` in dimension `2k` (`k ≥ 1`): `2^(k - 1)`. -/
def weylDimEven (k : Nat) : Nat := 2 ^ (k - 1)

/-- For all `k ≥ 1`, `dim(Dirac) = dim(S^+) + dim(S^-)`. -/
theorem dirac_eq_two_weyl (k : Nat) (hk : 1 ≤ k) :
    diracDimEven k = weylDimEven k + weylDimEven k := by
  simp only [diracDimEven, weylDimEven]
  cases k with
  | zero => omega
  | succ m =>
    simp only [Nat.add_sub_cancel, Nat.pow_succ]
    omega

/-- Total Weyl multiplicity of a representation list. -/
def totalStates (rep : List (Nat × Int)) : Nat :=
  rep.foldl (fun acc p => acc + p.1) 0

/-- Linear `U(1)_Y` trace `∑ mult · (6Y)` (gravitational-hypercharge anomaly). -/
def traceY (rep : List (Nat × Int)) : Int :=
  rep.foldl (fun acc p => acc + (p.1 : Int) * p.2) 0

/-- Cubic `U(1)_Y` trace `∑ mult · (6Y)³` (pure hypercharge cubic anomaly). -/
def traceY3 (rep : List (Nat × Int)) : Int :=
  rep.foldl (fun acc p => acc + (p.1 : Int) * p.2 * p.2 * p.2) 0

end GUCore.Spin77Branching

end
