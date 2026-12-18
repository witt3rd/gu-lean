module

@[expose] public section

/-! Integer matrix and vector operations for finite examples. -/

namespace GUCore.ShiabAudit

/-- Two-by-two integer matrix, not a bundle operator. -/
structure Mat2 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def Mat2.add (X Y : Mat2) : Mat2 :=
  ⟨X.a11 + Y.a11, X.a12 + Y.a12, X.a21 + Y.a21, X.a22 + Y.a22⟩

def Mat2.sub (X Y : Mat2) : Mat2 :=
  ⟨X.a11 - Y.a11, X.a12 - Y.a12, X.a21 - Y.a21, X.a22 - Y.a22⟩

def Mat2.neg (X : Mat2) : Mat2 :=
  ⟨-X.a11, -X.a12, -X.a21, -X.a22⟩

def Mat2.mul (X Y : Mat2) : Mat2 :=
  ⟨X.a11 * Y.a11 + X.a12 * Y.a21, X.a11 * Y.a12 + X.a12 * Y.a22,
   X.a21 * Y.a11 + X.a22 * Y.a21, X.a21 * Y.a12 + X.a22 * Y.a22⟩

def Mat2.transpose (X : Mat2) : Mat2 :=
  ⟨X.a11, X.a21, X.a12, X.a22⟩

def Mat2.trace (X : Mat2) : Int := X.a11 + X.a22

def Mat2.comm (X Y : Mat2) : Mat2 := Mat2.sub (Mat2.mul X Y) (Mat2.mul Y X)

def Mat2.anticomm (X Y : Mat2) : Mat2 := Mat2.add (Mat2.mul X Y) (Mat2.mul Y X)

def Mat2.IsSkew (X : Mat2) : Prop := X.transpose = X.neg

def Mat2.IsSym (X : Mat2) : Prop := X.transpose = X

/-- `2D` integer vector for the finite-dimensional variational pairing witness. -/
structure Vec2 where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def Vec2.dot (u v : Vec2) : Int := u.x * v.x + u.y * v.y

def Mat2.apply (L : Mat2) (v : Vec2) : Vec2 :=
  ⟨L.a11 * v.x + L.a12 * v.y, L.a21 * v.x + L.a22 * v.y⟩

end GUCore.ShiabAudit

end
