module

public import GUCore.Foundations.Signature

@[expose] public section

/-! A3: exterior degrees and fibre ranks for a rank-91 surrogate, not draft (3.34). -/

namespace GUCore.ShiabAudit

open GUCore.ObserverseSignature

/-- Binomial coefficient `C(n, k)` (dimension of `Λ^k(ℝ^n)`). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Binomial arithmetic does not rule out the contraction (9.3). -/
theorem shiab_degree_and_dim_audit :
    binom 14 2 = 91 ∧
    binom 14 12 = 91 ∧
    binom 14 13 = 14 ∧
    binom 14 2 * soDim 14 = 8281 ∧
    binom 14 13 * soDim 14 = 1274 ∧
    14 - 2 ≠ 13 := by
  decide

end GUCore.ShiabAudit

end
