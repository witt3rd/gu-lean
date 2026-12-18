module

public import GUCore.Audits.Swerve.Quadratic

@[expose] public section

/-! A4: transpose symmetry in a finite matrix model only. -/

namespace GUCore.SteelmanAudit

open GUCore.ShiabAudit

/-- **(A4.5b, Obstruction)** In multi-component form, the `1/2` weight on `⟨T, S(T)⟩` yields
    `(S + Sᵀ) T = 2 S T` for all `T` **if and only if** `S` is self-adjoint (`Sᵀ = S`). -/
theorem swerve_self_adjoint_iff (S : Mat2) :
    (∀ T : Vec2, (Mat2.add S S.transpose).apply T = (Mat2.add S S).apply T) ↔ S.IsSym := by
  constructor
  · intro h
    have h1 := h ⟨1, 0⟩
    have h2 := h ⟨0, 1⟩
    cases S with | mk s11 s12 s21 s22 =>
    simp only [Mat2.add, Mat2.transpose, Mat2.apply, Vec2.mk.injEq] at h1 h2
    simp only [Mat2.IsSym, Mat2.transpose, Mat2.mk.injEq]
    exact ⟨trivial, by omega, by omega, trivial⟩
  · intro hSym T
    simp only [Mat2.IsSym] at hSym
    rw [hSym]

/-- **(A4.5c, Variational Equivalence)** Connecting directly to `quadratic_first_variation`:
    the first variation `⟨α, S(T)⟩ + ⟨T, S(α)⟩` of `⟨T, S(T)⟩` equals `2 ⟨α, S(T)⟩`
    for all `T, α` **if and only if** `Sᵀ = S`. -/
theorem swerve_variation_self_adjoint_iff (S : Mat2) :
    (∀ T α : Vec2, Vec2.dot α (S.apply T) + Vec2.dot T (S.apply α) =
      2 * Vec2.dot α (S.apply T)) ↔ S.IsSym := by
  constructor
  · intro h
    have h12 := h ⟨0, 1⟩ ⟨1, 0⟩
    have h21 := h ⟨1, 0⟩ ⟨0, 1⟩
    cases S with | mk s11 s12 s21 s22 =>
    simp only [Vec2.dot, Mat2.apply] at h12 h21
    simp only [Mat2.IsSym, Mat2.transpose, Mat2.mk.injEq]
    exact ⟨trivial, by omega, by omega, trivial⟩
  · intro hSym T α
    rw [quadratic_first_variation]
    simp only [Mat2.IsSym] at hSym
    rw [hSym]
    cases S; cases T; cases α
    simp only [Vec2.dot, Mat2.apply, Mat2.add, Int.add_mul, Int.mul_add]
    omega

/-- Non-vacuity witness for `swerve_self_adjoint_iff`: `rotGenJ` is not self-adjoint and
    explicitly fails `(S + Sᵀ) T = 2 S T` at `T = (1, 0)`. -/
theorem swerve_self_adjoint_obstruction_witness :
    ¬ rotGenJ.IsSym ∧
    (Mat2.add rotGenJ rotGenJ.transpose).apply ⟨1, 0⟩ ≠ (Mat2.add rotGenJ rotGenJ).apply ⟨1, 0⟩ := by
  simp only [Mat2.IsSym]
  decide

end GUCore.SteelmanAudit

end
