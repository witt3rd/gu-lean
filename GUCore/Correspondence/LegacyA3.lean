module

public import GUCore.Audits.Observerse.Counts
public import GUCore.Reconstructions.GU001R1.PlusRule
public import GUCore.Audits.Shiab.Degrees
public import GUCore.Audits.Swerve.Quadratic

@[expose] public section

/-! Legacy bundle combining audit models and GU-001-R1; no equivalence of branches. -/

namespace GUCore.ShiabAudit

open GUCore.ObserverseSignature

/-- Compatibility theorem only: torsion uses the plus rule. -/
theorem shiab_audit_capstone :
    (∀ {R : Type} (D : DiffRing R) (one : R),
      (∀ a, D.mul one a = a) →
      (∀ a b c, D.mul a (D.sub b c) = D.sub (D.mul a b) (D.mul a c)) →
      (∀ a b c, D.mul (D.sub a b) c = D.sub (D.mul a c) (D.mul b c)) →
      ∀ eps epsInv h hInv varpi : R, D.mul epsInv eps = one →
        let eps' := D.mul eps h
        let epsInv' := D.mul hInv epsInv
        let varpi' := D.add (D.mul (D.mul hInv varpi) h) (D.mul hInv (D.d0 h))
        let T_old := D.sub varpi (D.mul epsInv (D.d0 eps))
        let T_new := D.sub varpi' (D.mul epsInv' (D.d0 eps'))
        T_new = D.mul (D.mul hInv T_old) h) ∧
    (binom 14 2 = 91 ∧ binom 14 12 = 91 ∧ binom 14 13 = 14 ∧
     binom 14 2 * soDim 14 = 8281 ∧ binom 14 13 * soDim 14 = 1274 ∧ 14 - 2 ≠ 13) ∧
    (∀ X Y : Mat2, X.IsSkew → Y.IsSkew → (Mat2.comm X Y).IsSkew) ∧
    (∀ X Y : Mat2, (Mat2.comm X Y).trace = 0) ∧
    (∀ X Y : Mat2, X.IsSkew → Y.IsSkew → (Mat2.anticomm X Y).IsSym) ∧
    (rotGenJ.IsSkew ∧ ¬ (Mat2.anticomm rotGenJ rotGenJ).IsSkew ∧
     (Mat2.anticomm rotGenJ rotGenJ).trace = -4) ∧
    (∀ L : Mat2, ∀ w α : Vec2,
      Vec2.dot α (L.apply w) + Vec2.dot w (L.apply α) =
      Vec2.dot α ((Mat2.add L L.transpose).apply w)) ∧
    ((Mat2.add rotGenJ rotGenJ.transpose).apply ⟨1, 0⟩ = ⟨0, 0⟩ ∧
     rotGenJ.apply ⟨1, 0⟩ ≠ ⟨0, 0⟩) :=
  ⟨fun D one h1 h2 h3 eps epsInv h hInv varpi hE =>
     augmented_torsion_equivariant D one h1 h2 h3 eps epsInv h hInv varpi hE,
   shiab_degree_and_dim_audit,
   commutator_skew_is_skew,
   commutator_trace_zero,
   anticommutator_skew_is_sym,
   ⟨anticommutator_leaves_skew.1, anticommutator_leaves_skew.2.1, anticommutator_leaves_skew.2.2.2⟩,
   quadratic_first_variation,
   variational_adjoint_obstruction⟩

end GUCore.ShiabAudit

end
