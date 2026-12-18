module

@[expose] public section

/-! A4: scalar polynomial surrogate, not the printed action (9.4). -/

namespace GUCore.SteelmanAudit

/-- Integer-cleared 1D cubic Swerve action `I(T) = 6 F₀ T + 3 (c₁ + κ₁) T² + c₂ T³`,
    representing `6 · (T · (F₀ + (1/2) c₁ T + (1/6) c₂ T² + (1/2) κ₁ T))`. -/
def swerveCubic1D (F0 c1 c2 k1 T : Int) : Int :=
  6 * F0 * T + 3 * (c1 + k1) * T * T + c2 * T * T * T

/-- Formal polynomial derivative `dI/dT` (coefficient of `s` in `I(T + s)`). -/
def swerveCubic1DDeriv (F0 c1 c2 k1 T : Int) : Int :=
  6 * F0 + 6 * (c1 + k1) * T + 3 * c2 * T * T

/-- Integer expansion with normalized cubic coefficient 1/6. No bracket normalization is inferred. -/
theorem swerve_cubic_scalar_derivative (F0 c1 c2 k1 T s : Int) :
    swerveCubic1D F0 c1 c2 k1 (T + s) - swerveCubic1D F0 c1 c2 k1 T =
      s * swerveCubic1DDeriv F0 c1 c2 k1 T +
      s * s * (3 * (c1 + k1) + 3 * c2 * T + c2 * s) := by
  simp only [swerveCubic1D, swerveCubic1DDeriv]
  generalize c1 + k1 = m
  have hLin : 6 * F0 * (T + s) - 6 * F0 * T = s * (6 * F0) := by
    rw [Int.mul_add, Int.mul_comm s (6 * F0)]; omega
  have hQuad : 3 * m * (T + s) * (T + s) - 3 * m * T * T =
      s * (6 * m * T) + s * s * (3 * m) := by
    have h1 : (T + s) * (T + s) = T * T + 2 * (s * T) + s * s := by
      simp only [Int.add_mul, Int.mul_add]
      rw [Int.mul_comm T s]
      omega
    have h2 : 3 * m * (T + s) * (T + s) = 3 * m * ((T + s) * (T + s)) := Int.mul_assoc _ _ _
    have h3 : 3 * m * T * T = 3 * m * (T * T) := Int.mul_assoc _ _ _
    rw [h2, h3, h1]
    simp only [Int.mul_add]
    have hm1 : 3 * m * (2 * (s * T)) = s * (6 * m * T) := by
      have : (6 : Int) * m * T = 2 * (3 * m * T) := by
        simp only [show (6 : Int) = 2 * 3 from rfl, Int.mul_assoc]
      rw [this]
      simp only [Int.mul_assoc, Int.mul_left_comm]
    have hm2 : 3 * m * (s * s) = s * s * (3 * m) := Int.mul_comm _ _
    rw [hm1, hm2]
    omega
  have hCub : c2 * (T + s) * (T + s) * (T + s) - c2 * T * T * T =
      s * (3 * c2 * T * T) + s * s * (3 * c2 * T) + s * s * (c2 * s) := by
    have h1 : (T + s) * (T + s) * (T + s) =
        T * T * T + 3 * (s * (T * T)) + 3 * (s * s * T) + s * s * s := by
      simp only [Int.add_mul, Int.mul_add]
      have a1 : T * s * T = s * (T * T) := by rw [Int.mul_comm T s, Int.mul_assoc]
      have a2 : s * T * T = s * (T * T) := Int.mul_assoc s T T
      have a3 : T * T * s = s * (T * T) := Int.mul_comm (T * T) s
      have b1 : T * s * s = s * s * T := by rw [Int.mul_assoc, Int.mul_comm T (s * s)]
      have b2 : s * T * s = s * s * T := by rw [Int.mul_comm s T, Int.mul_assoc, Int.mul_comm T (s * s)]
      rw [a1, a2, a3, b1, b2]
      omega
    have h2 : c2 * (T + s) * (T + s) * (T + s) = c2 * ((T + s) * (T + s) * (T + s)) := by
      rw [Int.mul_assoc, Int.mul_assoc, Int.mul_assoc]
    have h3 : c2 * T * T * T = c2 * (T * T * T) := by
      rw [Int.mul_assoc, Int.mul_assoc, Int.mul_assoc]
    rw [h2, h3, h1]
    simp only [Int.mul_add]
    have hc1 : c2 * (3 * (s * (T * T))) = s * (3 * c2 * T * T) := by
      simp only [Int.mul_assoc, Int.mul_left_comm]
    have hc2 : c2 * (3 * (s * s * T)) = s * s * (3 * c2 * T) := by
      simp only [Int.mul_assoc, Int.mul_left_comm]
    have hc3 : c2 * (s * s * s) = s * s * (c2 * s) := by
      simp only [Int.mul_assoc, Int.mul_left_comm]
    rw [hc1, hc2, hc3]
    omega
  have hRhs : s * (6 * F0 + 6 * m * T + 3 * c2 * T * T) +
      s * s * (3 * m + 3 * c2 * T + c2 * s) =
      (s * (6 * F0)) +
      (s * (6 * m * T) + s * s * (3 * m)) +
      (s * (3 * c2 * T * T) + s * s * (3 * c2 * T) + s * s * (c2 * s)) := by
    simp only [Int.mul_add]
    omega
  rw [hRhs, ← hLin, ← hQuad, ← hCub]
  omega

end GUCore.SteelmanAudit

end
