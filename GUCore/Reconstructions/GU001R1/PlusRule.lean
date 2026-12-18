module

public import GUCore.Foundations.DiffRing

@[expose] public section

/-! GU-001-R1: reviewer reconstruction, not the printed right action (6.13). -/

namespace GUCore.ShiabAudit

/-- Plus-sign cancellation with a left inverse for eps. No inverse law on hInv is required. -/
theorem augmented_torsion_equivariant {R : Type} (D : DiffRing R)
    (one : R)
    (one_mul : ∀ a, D.mul one a = a)
    (mul_sub : ∀ a b c, D.mul a (D.sub b c) = D.sub (D.mul a b) (D.mul a c))
    (sub_mul : ∀ a b c, D.mul (D.sub a b) c = D.sub (D.mul a c) (D.mul b c))
    (eps epsInv h hInv varpi : R)
    (hEpsInv : D.mul epsInv eps = one) :
    let eps' := D.mul eps h
    let epsInv' := D.mul hInv epsInv
    let varpi' := D.add (D.mul (D.mul hInv varpi) h) (D.mul hInv (D.d0 h))
    let T_old := D.sub varpi (D.mul epsInv (D.d0 eps))
    let T_new := D.sub varpi' (D.mul epsInv' (D.d0 eps'))
    T_new = D.mul (D.mul hInv T_old) h := by
  dsimp only
  rw [D.leibniz eps h, D.mul_add]
  have h1 : D.mul (D.mul hInv epsInv) (D.mul (D.d0 eps) h) =
      D.mul (D.mul hInv (D.mul epsInv (D.d0 eps))) h := by
    rw [D.mul_assoc, D.mul_assoc, D.mul_assoc]
  have h2 : D.mul (D.mul hInv epsInv) (D.mul eps (D.d0 h)) = D.mul hInv (D.d0 h) := by
    rw [D.mul_assoc, ← D.mul_assoc epsInv eps (D.d0 h), hEpsInv, one_mul]
  rw [h1, h2, D.sub_add_cancel_right]
  rw [mul_sub, sub_mul]

end GUCore.ShiabAudit

end
