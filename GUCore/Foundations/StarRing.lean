module

@[expose] public section

/-! Skew parts and unweighted products under an anti-involution. -/

namespace GUCore.SteelmanAudit

/-- Minimal algebraic interface for an associative ring with an anti-involution `adj`,
    modeling `X† = η⁻¹ Xᵀ η` on `Mat_n(ℝ)` for arbitrary dimension `n` and signature `(p, q)`
    (including `so(6, 4)` and `so(7, 7)`). -/
structure StarRing (R : Type) where
  zero : R
  add : R → R → R
  sub : R → R → R
  neg : R → R
  mul : R → R → R
  adj : R → R
  sub_self : ∀ x, sub x x = zero
  neg_sub : ∀ x y, neg (sub x y) = sub y x
  adj_add : ∀ x y, adj (add x y) = add (adj x) (adj y)
  adj_sub : ∀ x y, adj (sub x y) = sub (adj x) (adj y)
  adj_mul : ∀ x y, adj (mul x y) = mul (adj y) (adj x)
  adj_adj : ∀ x, adj (adj x) = x
  mul_neg_neg : ∀ x y, mul (neg x) (neg y) = mul x y
  add_comm : ∀ x y, add x y = add y x

/-- Twice the skew-adjoint projection in a `StarRing`: `skewPart x = x - x†`. -/
def StarRing.skewPart {R : Type} (S : StarRing R) (x : R) : R := S.sub x (S.adj x)

/-- Anticommutator `{x, y} = x y + y x` in a `StarRing`. -/
def StarRing.anticomm {R : Type} (S : StarRing R) (x y : R) : R := S.add (S.mul x y) (S.mul y x)

/-- Skew-adjoint predicate `x† = -x` (`x ∈ so(p, q)`). -/
def StarRing.IsSkew {R : Type} (S : StarRing R) (x : R) : Prop := S.adj x = S.neg x

/-- Self-adjoint predicate `x† = x`. -/
def StarRing.IsSym {R : Type} (S : StarRing R) (x : R) : Prop := S.adj x = x

/-- **(A4.4a, Positive — Arbitrary `so(p, q)`)** In any `StarRing`, `skewPart x = x - x†`
    is always skew-adjoint (`∈ so(p, q)`), staying strictly real without complexifying. -/
theorem StarRing.skewPart_is_skew {R : Type} (S : StarRing R) (x : R) :
    S.IsSkew (S.skewPart x) := by
  simp only [StarRing.IsSkew, StarRing.skewPart]
  rw [S.adj_sub, S.adj_adj, S.neg_sub]

/-- In any `StarRing`, the anticommutator `{x, y}` of two skew-adjoint elements is self-adjoint. -/
theorem StarRing.anticomm_skew_is_sym {R : Type} (S : StarRing R) (x y : R)
    (hx : S.IsSkew x) (hy : S.IsSkew y) : S.IsSym (S.anticomm x y) := by
  simp only [StarRing.IsSym, StarRing.anticomm]
  rw [S.adj_add, S.adj_mul, S.adj_mul, hx, hy, S.mul_neg_neg, S.mul_neg_neg, S.add_comm]

/-- In any `StarRing`, the skew-adjoint projection of any self-adjoint element is zero. -/
theorem StarRing.skewPart_of_sym {R : Type} (S : StarRing R) (x : R) (hx : S.IsSym x) :
    S.skewPart x = S.zero := by
  simp only [StarRing.skewPart]
  rw [hx, S.sub_self]

/-- The skew part of the unweighted anticommutator vanishes. -/
theorem StarRing.skewPart_anticomm_skew_eq_zero {R : Type} (S : StarRing R) (x y : R)
    (hx : S.IsSkew x) (hy : S.IsSkew y) :
    S.skewPart (S.anticomm x y) = S.zero :=
  S.skewPart_of_sym (S.anticomm x y) (S.anticomm_skew_is_sym x y hx hy)

end GUCore.SteelmanAudit

end
