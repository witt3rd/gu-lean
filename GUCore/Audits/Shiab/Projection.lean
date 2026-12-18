module

public import GUCore.Foundations.StarRing
public import GUCore.Foundations.IntegerMatrices

@[expose] public section

/-! A4: real matrix projection examples; the draft also allows imaginary coefficients. -/

namespace GUCore.SteelmanAudit

open GUCore.ShiabAudit

/-- Zero `2 × 2` matrix. -/
def mat2Zero : Mat2 := ⟨0, 0, 0, 0⟩

/-- Twice the skew-symmetric projection of a `2 × 2` matrix: `skewPart M = M - Mᵀ`. -/
def skewPart (M : Mat2) : Mat2 := Mat2.sub M M.transpose

/-- Non-vacuity witness 1 for `StarRing`: Euclidean `Mat2` (`so(2)`) with ordinary transpose. -/
def mat2StarRing : StarRing Mat2 where
  zero := mat2Zero
  add := Mat2.add
  sub := Mat2.sub
  neg := Mat2.neg
  mul := Mat2.mul
  adj := Mat2.transpose
  sub_self := fun X => by
    cases X; simp only [Mat2.sub, mat2Zero, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩
  neg_sub := fun X Y => by
    cases X; cases Y; simp only [Mat2.neg, Mat2.sub, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩
  adj_add := fun X Y => by cases X; cases Y; rfl
  adj_sub := fun X Y => by cases X; cases Y; rfl
  adj_mul := fun X Y => by
    cases X with | mk x11 x12 x21 x22 =>
    cases Y with | mk y11 y12 y21 y22 =>
    simp only [Mat2.transpose, Mat2.mul, Mat2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [Int.mul_comm x11 y11, Int.mul_comm x12 y21]
    · rw [Int.mul_comm x21 y11, Int.mul_comm x22 y21]
    · rw [Int.mul_comm x11 y12, Int.mul_comm x12 y22]
    · rw [Int.mul_comm x21 y12, Int.mul_comm x22 y22]
  adj_adj := fun X => by cases X; rfl
  mul_neg_neg := fun X Y => by
    cases X; cases Y
    simp only [Mat2.mul, Mat2.neg, Int.neg_mul, Int.mul_neg, Int.neg_neg]
  add_comm := fun X Y => by
    cases X; cases Y; simp only [Mat2.add, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩

/-- Indefinite-signature adjoint `X† = η⁻¹ Xᵀ η` for `η = diag(1, -1)` (modeling `so(1, 1)`). -/
def Mat2.indefAdj (X : Mat2) : Mat2 := ⟨X.a11, -X.a21, -X.a12, X.a22⟩

/-- Non-vacuity witness 2 for `StarRing`: indefinite-signature `Mat2` (`so(1, 1)`). -/
def mat2IndefStarRing : StarRing Mat2 where
  zero := mat2Zero
  add := Mat2.add
  sub := Mat2.sub
  neg := Mat2.neg
  mul := Mat2.mul
  adj := Mat2.indefAdj
  sub_self := mat2StarRing.sub_self
  neg_sub := mat2StarRing.neg_sub
  adj_add := fun X Y => by
    cases X; cases Y; simp only [Mat2.indefAdj, Mat2.add, Mat2.mk.injEq]; exact ⟨trivial, by omega, by omega, trivial⟩
  adj_sub := fun X Y => by
    cases X; cases Y; simp only [Mat2.indefAdj, Mat2.sub, Mat2.mk.injEq]; exact ⟨trivial, by omega, by omega, trivial⟩
  adj_mul := fun X Y => by
    cases X with | mk x11 x12 x21 x22 =>
    cases Y with | mk y11 y12 y21 y22 =>
    simp only [Mat2.indefAdj, Mat2.mul, Mat2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      rw [Int.mul_comm x11 y11, Int.mul_comm x12 y21]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_add]
      rw [Int.mul_comm x21 y11, Int.mul_comm x22 y21]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_add]
      rw [Int.mul_comm x11 y12, Int.mul_comm x12 y22]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      rw [Int.mul_comm x21 y12, Int.mul_comm x22 y22]
  adj_adj := fun X => by
    cases X; simp only [Mat2.indefAdj, Int.neg_neg]
  mul_neg_neg := mat2StarRing.mul_neg_neg
  add_comm := mat2StarRing.add_comm

/-- Standard boost generator `K = [[0, 1], [1, 0]] ∈ so(1, 1) ⊂ so(p, q)` (`p, q ≥ 1`). -/
def boostGenK : Mat2 := ⟨0, 1, 1, 0⟩

/-- Concrete Euclidean `Mat2` specialization of `StarRing.skewPart_is_skew`. -/
theorem skewPart_is_skew (M : Mat2) : (skewPart M).IsSkew :=
  mat2StarRing.skewPart_is_skew M

/-- Concrete Euclidean `Mat2` specialization of `StarRing.skewPart_anticomm_skew_eq_zero`. -/
theorem skewPart_anticomm_skew_eq_zero (X Y : Mat2) (hX : X.IsSkew) (hY : Y.IsSkew) :
    skewPart (Mat2.anticomm X Y) = mat2Zero :=
  mat2StarRing.skewPart_anticomm_skew_eq_zero X Y hX hY

/-- Indefinite-signature `so(1, 1)` witness: boost generator `K` is `η`-skew (`K† = -K`),
    `{K, K} = 2 I₂ ≠ 0`, yet `skewPart({K, K}) = 0`. -/
theorem indef_boost_anticomm_projection_zero :
    mat2IndefStarRing.IsSkew boostGenK ∧
    mat2IndefStarRing.anticomm boostGenK boostGenK ≠ mat2Zero ∧
    mat2IndefStarRing.skewPart (mat2IndefStarRing.anticomm boostGenK boostGenK) = mat2Zero := by
  have hK : mat2IndefStarRing.IsSkew boostGenK := rfl
  refine ⟨hK, by decide, ?_⟩
  exact mat2IndefStarRing.skewPart_anticomm_skew_eq_zero boostGenK boostGenK hK hK

end GUCore.SteelmanAudit

end
