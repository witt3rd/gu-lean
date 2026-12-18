module

@[expose] public section

/-! Dimension formula for a stipulated gamma-traceless remainder. No equivariant splitting is constructed. -/

namespace GUCore.SteelmanAudit

/-- Pure Rarita–Schwinger dimension `dim R(W) = (dim W - 1) · dim S(W)` from `W ⊗ S = S ⊕ R`. -/
def raritaDim (dW sW : Nat) : Nat := (dW - 1) * sW

/-- **(A4.1, Positive — Weinstein Eq. 11.3)** Exact Rarita–Schwinger direct-sum identity:
    for all `u, v ≥ 1` and spinor dimensions `sU, sV`,
    `dim R(U ⊕ V) = dim(R(U) ⊗ S(V)) + dim(S(U) ⊗ R(V)) + dim(S(U) ⊗ S(V))`. -/
theorem rarita_schwinger_direct_sum_dim (u v sU sV : Nat) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    raritaDim (u + v) (sU * sV) =
      raritaDim u sU * sV + sU * raritaDim v sV + sU * sV := by
  simp only [raritaDim]
  cases u with
  | zero => omega
  | succ u' =>
    cases v with
    | zero => omega
    | succ v' =>
      have h1 : u' + 1 + (v' + 1) - 1 = u' + v' + 1 := by omega
      have h2 : u' + 1 - 1 = u' := by omega
      have h3 : v' + 1 - 1 = v' := by omega
      rw [h1, h2, h3]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm]

end GUCore.SteelmanAudit

end
