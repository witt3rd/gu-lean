module

@[expose] public section

/-! Algebra for the Leibniz cancellation and its zero-derivation witness. -/

namespace GUCore.ShiabAudit

/-- Minimal algebraic interface for a unital associative ring equipped with a derivation `d0`
    satisfying the Leibniz rule `d0 (x * y) = d0 x * y + x * d0 y`. -/
structure DiffRing (R : Type) where
  add : R → R → R
  sub : R → R → R
  mul : R → R → R
  d0  : R → R
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  sub_add_cancel_right : ∀ a b c, sub (add a c) (add b c) = sub a b
  leibniz : ∀ x y, d0 (mul x y) = add (mul (d0 x) y) (mul x (d0 y))

/-- Non-vacuity witness for `DiffRing`: `Int` with the zero derivation `d0 = 0`. -/
def intDiffRing : DiffRing Int where
  add := (· + ·)
  sub := (· - ·)
  mul := (· * ·)
  d0 := fun _ => 0
  mul_assoc := Int.mul_assoc
  mul_add := Int.mul_add
  add_mul := Int.add_mul
  sub_add_cancel_right := fun a b c => by omega
  leibniz := fun _ _ => by simp

end GUCore.ShiabAudit

end
