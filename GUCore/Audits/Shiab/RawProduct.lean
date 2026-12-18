module

public import GUCore.Foundations.IntegerMatrices

@[expose] public section

/-! A3: raw real products only, not the i-weighted product (12.27). AUD-002. -/

namespace GUCore.ShiabAudit

/-- **(A3.3a, Kinematic)** The commutator `[X, Y] = XY - YX` of two skew-symmetric matrices
    remains skew-symmetric (`∈ so(n)`). -/
theorem commutator_skew_is_skew (X Y : Mat2) (hX : X.IsSkew) (hY : Y.IsSkew) :
    (Mat2.comm X Y).IsSkew := by
  cases X with | mk x11 x12 x21 x22 =>
  cases Y with | mk y11 y12 y21 y22 =>
  simp only [Mat2.IsSkew, Mat2.transpose, Mat2.neg, Mat2.mk.injEq] at hX hY
  rcases hX with ⟨hx11, hx12, hx21, hx22⟩
  rcases hY with ⟨hy11, hy12, hy21, hy22⟩
  have hx11' : x11 = 0 := by omega
  have hx22' : x22 = 0 := by omega
  have hy11' : y11 = 0 := by omega
  have hy22' : y22 = 0 := by omega
  subst hx11'; subst hx22'; subst hy11'; subst hy22'
  simp only [Mat2.IsSkew, Mat2.comm, Mat2.sub, Mat2.mul, Mat2.transpose, Mat2.neg, Mat2.mk.injEq]
  have h1 : x12 * y21 = y21 * x12 := Int.mul_comm _ _
  have h2 : x21 * y12 = y12 * x21 := Int.mul_comm _ _
  have h3 : x21 = -x12 := by omega
  have h4 : y21 = -y12 := by omega
  subst h3; subst h4
  refine ⟨?_, ?_, ?_, ?_⟩
  · have : x12 * -y12 = -(x12 * y12) := Int.mul_neg _ _
    have : y12 * -x12 = -(y12 * x12) := Int.mul_neg _ _
    have : x12 * y12 = y12 * x12 := Int.mul_comm _ _
    omega
  · omega
  · omega
  · have : -x12 * y12 = -(x12 * y12) := Int.neg_mul _ _
    have : -y12 * x12 = -(y12 * x12) := Int.neg_mul _ _
    have : x12 * y12 = y12 * x12 := Int.mul_comm _ _
    omega

/-- Trace of a two-by-two commutator. -/
theorem commutator_trace_zero (X Y : Mat2) :
    (Mat2.comm X Y).trace = 0 := by
  cases X with | mk x11 x12 x21 x22 =>
  cases Y with | mk y11 y12 y21 y22 =>
  simp only [Mat2.comm, Mat2.sub, Mat2.mul, Mat2.trace]
  have h1 : x11 * y11 = y11 * x11 := Int.mul_comm _ _
  have h2 : x12 * y21 = y21 * x12 := Int.mul_comm _ _
  have h3 : x21 * y12 = y12 * x21 := Int.mul_comm _ _
  have h4 : x22 * y22 = y22 * x22 := Int.mul_comm _ _
  omega

/-- Raw anticommutator of skew matrices is symmetric. -/
theorem anticommutator_skew_is_sym (X Y : Mat2) (hX : X.IsSkew) (hY : Y.IsSkew) :
    (Mat2.anticomm X Y).IsSym := by
  cases X with | mk x11 x12 x21 x22 =>
  cases Y with | mk y11 y12 y21 y22 =>
  simp only [Mat2.IsSkew, Mat2.transpose, Mat2.neg, Mat2.mk.injEq] at hX hY
  rcases hX with ⟨hx11, hx12, hx21, hx22⟩
  rcases hY with ⟨hy11, hy12, hy21, hy22⟩
  have hx11' : x11 = 0 := by omega
  have hx22' : x22 = 0 := by omega
  have hy11' : y11 = 0 := by omega
  have hy22' : y22 = 0 := by omega
  subst hx11'; subst hx22'; subst hy11'; subst hy22'
  simp only [Mat2.IsSym, Mat2.anticomm, Mat2.add, Mat2.mul, Mat2.transpose, Mat2.mk.injEq]
  refine ⟨trivial, ?_, ?_, trivial⟩
  · omega
  · omega

/-- Standard rotation generator `J = [[0, 1], [-1, 0]] ∈ so(2) ⊂ so(p, q)`. -/
def rotGenJ : Mat2 := ⟨0, 1, -1, 0⟩

/-- The raw product can leave the real skew subspace. -/
theorem anticommutator_leaves_skew :
    rotGenJ.IsSkew ∧
    ¬ (Mat2.anticomm rotGenJ rotGenJ).IsSkew ∧
    (Mat2.anticomm rotGenJ rotGenJ).IsSym ∧
    (Mat2.anticomm rotGenJ rotGenJ).trace = -4 := by
  simp only [Mat2.IsSkew, Mat2.IsSym]
  decide

end GUCore.ShiabAudit

end
