module

public import GUCore.Audits.Spinors.Components
public import GUCore.Correspondence.LegacyA3
public import GUCore.Audits.Spinors.Remainder
public import GUCore.Audits.Shiab.Projection
public import GUCore.Audits.Swerve.Scalar
public import GUCore.Audits.Swerve.Matrix

@[expose] public section

/-! Legacy collection of checks, not a proof of the GU field equations. -/

namespace GUCore.SteelmanAudit

open GUCore.Spin77Branching
open GUCore.ShiabAudit

/-- Compatibility theorem collecting dimensions, raw projection and surrogate variations. -/
theorem steelman_audit_capstone :
    (∀ u v sU sV : Nat, 1 ≤ u → 1 ≤ v →
      raritaDim (u + v) (sU * sV) =
        raritaDim u sU * sV + sU * raritaDim v sV + sU * sV) ∧
    (raritaDim 14 (weylDimEven 7) = 832 ∧
     2 * (raritaDim 4 (weylDimEven 2) * weylDimEven 5) = 192 ∧
     2 * (weylDimEven 2 * raritaDim 10 (weylDimEven 5)) = 576 ∧
     2 * (weylDimEven 2 * weylDimEven 5) = weylDimEven 7) ∧
    ((((weylDimEven 5 + weylDimEven 5 : Nat) : Int) -
      ((weylDimEven 5 + weylDimEven 5 : Nat) : Int) = 0) ∧
     raritaDim 10 (weylDimEven 5) = 144 ∧
     raritaDim 10 (weylDimEven 5) ≠ weylDimEven 5) ∧
    (∀ {R : Type} (S : StarRing R) (x : R), S.IsSkew (S.skewPart x)) ∧
    (∀ {R : Type} (S : StarRing R) (x y : R),
      S.IsSkew x → S.IsSkew y → S.skewPart (S.anticomm x y) = S.zero) ∧
    (∀ F0 c1 c2 k1 T s : Int,
      swerveCubic1D F0 c1 c2 k1 (T + s) - swerveCubic1D F0 c1 c2 k1 T =
        s * swerveCubic1DDeriv F0 c1 c2 k1 T +
        s * s * (3 * (c1 + k1) + 3 * c2 * T + c2 * s)) ∧
    (∀ S : Mat2,
      (∀ T α : Vec2, Vec2.dot α (S.apply T) + Vec2.dot T (S.apply α) =
        2 * Vec2.dot α (S.apply T)) ↔ S.IsSym) ∧
    (¬ rotGenJ.IsSym ∧
     (Mat2.add rotGenJ rotGenJ.transpose).apply ⟨1, 0⟩ ≠ (Mat2.add rotGenJ rotGenJ).apply ⟨1, 0⟩) :=
  ⟨rarita_schwinger_direct_sum_dim,
   ⟨by rw [gu_rarita_schwinger_832_split.2.2.2.2.2.1, gu_rarita_schwinger_832_split.2.2.2.2.2.2],
    gu_rarita_schwinger_832_split.2.2.1,
    gu_rarita_schwinger_832_split.2.2.2.1,
    gu_rarita_schwinger_832_split.2.2.2.2.1⟩,
   ⟨gu_two_plus_one_exotic_and_vectorlike.1,
    gu_two_plus_one_exotic_and_vectorlike.2.2.1,
    gu_two_plus_one_exotic_and_vectorlike.2.2.2.1⟩,
   fun S x => S.skewPart_is_skew x,
   fun S x y hx hy => S.skewPart_anticomm_skew_eq_zero x y hx hy,
   swerve_cubic_scalar_derivative,
   swerve_variation_self_adjoint_iff,
   swerve_self_adjoint_obstruction_witness⟩

end GUCore.SteelmanAudit

end
