module

public import GUCore.Audits.Shiab.RawProduct

@[expose] public section

/-! A3: finite integer quadratic identity, not a field variation. -/

namespace GUCore.ShiabAudit

/-- **(A3.4a, Kinematic)** For any linear operator `L`, the first variation of the quadratic
    functional `I(w) = ⟨w, L w⟩` in direction `α` (the coefficient of `s` in `I(w + s α)`)
    is `⟨α, (L + Lᵀ) w⟩`. -/
theorem quadratic_first_variation (L : Mat2) (w α : Vec2) :
    Vec2.dot α (L.apply w) + Vec2.dot w (L.apply α) =
    Vec2.dot α ((Mat2.add L L.transpose).apply w) := by
  cases L with | mk l11 l12 l21 l22 =>
  cases w with | mk wx wy =>
  cases α with | mk ax ay =>
  simp only [Vec2.dot, Mat2.apply, Mat2.add, Mat2.transpose, Int.mul_add, Int.add_mul]
  have h1 : wx * (l11 * ax) = ax * (l11 * wx) := by
    rw [← Int.mul_assoc, Int.mul_comm wx l11, Int.mul_assoc, Int.mul_comm wx ax,
        ← Int.mul_assoc, Int.mul_comm l11 ax, Int.mul_assoc]
  have h2 : wx * (l12 * ay) = ay * (l12 * wx) := by
    rw [← Int.mul_assoc, Int.mul_comm wx l12, Int.mul_assoc, Int.mul_comm wx ay,
        ← Int.mul_assoc, Int.mul_comm l12 ay, Int.mul_assoc]
  have h3 : wy * (l21 * ax) = ax * (l21 * wy) := by
    rw [← Int.mul_assoc, Int.mul_comm wy l21, Int.mul_assoc, Int.mul_comm wy ax,
        ← Int.mul_assoc, Int.mul_comm l21 ax, Int.mul_assoc]
  have h4 : wy * (l22 * ay) = ay * (l22 * wy) := by
    rw [← Int.mul_assoc, Int.mul_comm wy l22, Int.mul_assoc, Int.mul_comm wy ay,
        ← Int.mul_assoc, Int.mul_comm l22 ay, Int.mul_assoc]
  omega

/-- A particular nonsymmetric matrix witnesses failure of the simplification. -/
theorem variational_adjoint_obstruction :
    let w : Vec2 := ⟨1, 0⟩
    (Mat2.add rotGenJ rotGenJ.transpose).apply w = ⟨0, 0⟩ ∧
    rotGenJ.apply w ≠ ⟨0, 0⟩ := by
  decide

end GUCore.ShiabAudit

end
