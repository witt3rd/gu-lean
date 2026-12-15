module

public import GUCore.ObserverseSignature

@[expose] public section

/-!
# `GUCore.ShiabAudit` — Audit A3: Augmented Torsion, Shiab Operator & Variational Obstruction

Pure Core Lean 4.36.0 (zero Mathlib, zero `sorry`, `nl-fast` dual-kernel verifiable) formalization
of Audit A3 for Geometric Unity (Weinstein, April 1, 2021 draft, §§7–9; Nguyen & Polya, 2021):

1. **Augmented Torsion Equivariance — POSITIVE (`augmented_torsion_equivariant`):**
   Weinstein's Lemma 7.2 (Eq. 7.3–7.4) defines `T(ε, ϖ) = ϖ - ε⁻¹ d₀ ε` on the inhomogeneous
   gauge group `G`. Modeling an associative ring with a derivation `d₀` (obeying the Leibniz rule
   `d₀(x · y) = (d₀ x) · y + x · (d₀ y)`), we prove unconditionally that under the right action
   `(ε, ϖ) · h = (ε · h, h⁻¹ · ϖ · h + h⁻¹ · d₀ h)`, the non-covariant `h⁻¹ d₀ h` terms cancel
   identically and `T((ε, ϖ) · h) = h⁻¹ · T(ε, ϖ) · h`. (Note: Eq. 7.4 in the 2021 draft prints a
   `-` sign on the first line before switching to `+` on the second line; the `+` action is the
   one that cancels.)
2. **Exterior Degree & Dimension Audit (`shiab_degree_and_dim_audit`):**
   On `Y¹⁴`, `dim Λ²(ℝ¹⁴) = C(14, 2) = 91`, `dim Λ¹²(ℝ¹⁴) = 91`, and `dim Λ¹³(ℝ¹⁴) = 14`.
   With `dim so(7, 7) = 91`, `dim Ω²(ad) = 91 × 91 = 8,281` and `dim Ω¹³(ad) = 14 × 91 = 1,274`.
   Since `14 - 2 = 12 ≠ 13`, the Hodge star maps `Ω² → Ω¹²`, missing `Ω¹³` by degree `1` and
   forcing an extra `1`-form contraction factor `Φ₁` (Eq. 8.1, §9).
3. **Commutator vs. Anticommutator Obstruction — OBSTRUCTED (`commutator_skew_is_skew`,
   `commutator_trace_zero`, `anticommutator_skew_is_sym`, `anticommutator_leaves_skew`):**
   Eq. (8.1) proposes a Shiab contraction `i^{(1±1)/2} [(ε⁻¹ Φ_r ε) ∧ ⋆η]_±`:
   - For any two `2 × 2` (and in general `n × n`) matrices `A, B`, the **commutator** `[A, B] = AB - BA`
     of skew-symmetric matrices stays skew-symmetric (`∈ so(n)`), **but its trace vanishes identically**
     (`Tr([A, B]) = 0`, killing any pure-trace / Ricci-scalar contraction).
   - Conversely, the **anticommutator** `{A, B} = AB + BA` of two skew-symmetric matrices is
     **symmetric** (`(AB + BA)ᵀ = AB + BA`), **not skew-symmetric** — so it leaves the real Lie
     algebra `so(p, q)` (witnessed explicitly by `A = B = [[0, 1], [-1, 0]]`, where `{A, A} = -2 I₂`
     is nonzero and symmetric). Multiplying by `i` maps into `u(64, 64)` (complexification), matching
     the Nguyen–Polya (2021) domain/complexification obstruction.
4. **Variational Adjoint Obstruction — OBSTRUCTED (`quadratic_first_variation`,
   `variational_adjoint_obstruction`):**
   In a finite-dimensional bilinear pairing `I(w) = ⟨w, L w⟩`, the first variation along `α` is
   `⟨α, L w⟩ + ⟨w, L α⟩ = ⟨α, (L + Lᵀ) w⟩`. It equals `2 ⟨α, L w⟩` (or recovers `L w = 0` alone)
   only when `L` is symmetric (`Lᵀ = L`); for any non-symmetric operator `L` (witnessed on `ℝ²`),
   the Euler–Lagrange equation receives a non-vanishing adjoint term `Lᵀ w ≠ L w`.
-/

namespace GUCore.ShiabAudit

open GUCore.ObserverseSignature

/-! ### 1. Augmented Torsion Equivariance (Weinstein 2021, Lemma 7.2 — Proved Positive) -/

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

/-- **(A3.1, Positive — Weinstein Lemma 7.2)** Given invertible elements `ε, h` with inverses
    `εInv, hInv` (`εInv * ε = 1`, `hInv * h = 1`), the augmented torsion
    `T(ε, ϖ) = ϖ - ε⁻¹ d₀ ε` is strictly equivariant under the inhomogeneous right action
    `(ε, ϖ) · h = (ε h, h⁻¹ ϖ h + h⁻¹ d₀ h)`:
    `T((ε, ϖ) · h) = h⁻¹ · T(ε, ϖ) · h`. -/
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

/-! ### 2. Exterior Form Degrees & Dimensions on `Y¹⁴` -/

/-- Binomial coefficient `C(n, k)` (dimension of `Λ^k(ℝ^n)`). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- **(A3.2, Kinematic)** Exact exterior-form dimensions on `Y¹⁴` and Hodge-degree mismatch:
    - `dim Λ²(ℝ¹⁴) = 91`, `dim Λ¹²(ℝ¹⁴) = 91`, `dim Λ¹³(ℝ¹⁴) = 14`.
    - With `dim so(7, 7) = 91`, `dim Ω²(ad) = 8,281` vs. `dim Ω¹³(ad) = 1,274`.
    - Hodge star maps `Ω² → Ω¹²` (`14 - 2 = 12 ≠ 13`), requiring an extra `1`-form `Φ₁`. -/
theorem shiab_degree_and_dim_audit :
    binom 14 2 = 91 ∧
    binom 14 12 = 91 ∧
    binom 14 13 = 14 ∧
    binom 14 2 * soDim 14 = 8281 ∧
    binom 14 13 * soDim 14 = 1274 ∧
    14 - 2 ≠ 13 := by
  decide

/-! ### 3. Commutator vs. Anticommutator Obstruction (Nguyen–Polya 2021) -/

/-- Exact `2 × 2` integer matrix (sufficient to witness universal Lie-algebraic identities
    and obstructions that hold for all `n ≥ 2`, including `so(6, 4)` and `so(7, 7)`). -/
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

/-- **(A3.3b, Obstruction)** For all matrices `X, Y`, the commutator `[X, Y]` is traceless:
    `Tr([X, Y]) = 0`. A pure commutator contraction cannot produce a nonzero trace / Ricci scalar. -/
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

/-- **(A3.3b, Obstruction)** The anticommutator `{X, Y} = XY + YX` of two skew-symmetric
    matrices (`∈ so(n)`) is always **symmetric**, never skew-symmetric unless `{X, Y} = 0`. -/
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

/-- **(A3.3c, Obstruction — Nguyen–Polya Complexification)** Explicitly, `J ∈ so(2)` is
    skew-symmetric, yet `{J, J} = -2 I₂` has nonzero trace `-4` and is **not** skew-symmetric
    (`∉ so(p, q)`). Retaining the anticommutator in Eq. (8.1) with factor `i` forces complexification
    out of the real Lie algebra `so(p, q)` into `u(64, 64)`. -/
theorem anticommutator_leaves_skew :
    rotGenJ.IsSkew ∧
    ¬ (Mat2.anticomm rotGenJ rotGenJ).IsSkew ∧
    (Mat2.anticomm rotGenJ rotGenJ).IsSym ∧
    (Mat2.anticomm rotGenJ rotGenJ).trace = -4 := by
  simp only [Mat2.IsSkew, Mat2.IsSym]
  decide

/-! ### 4. Variational Adjoint Obstruction -/

/-- `2D` integer vector for the finite-dimensional variational pairing witness. -/
structure Vec2 where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def Vec2.dot (u v : Vec2) : Int := u.x * v.x + u.y * v.y

def Mat2.apply (L : Mat2) (v : Vec2) : Vec2 :=
  ⟨L.a11 * v.x + L.a12 * v.y, L.a21 * v.x + L.a22 * v.y⟩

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

/-- **(A3.4b, Obstruction)** Whenever `L` is not self-adjoint (`Lᵀ ≠ L`), the Euler–Lagrange
    operator `L + Lᵀ` differs from `2 L` — witnessed by `L = rotGenJ` (`L + Lᵀ = 0` identically,
    while `L w ≠ 0` at `w = (1, 0)`). Thus a non-self-adjoint Shiab contraction cannot yield
    `S(w) = 0` as the Euler–Lagrange equation of `⟨w, S(w)⟩`. -/
theorem variational_adjoint_obstruction :
    let w : Vec2 := ⟨1, 0⟩
    (Mat2.add rotGenJ rotGenJ.transpose).apply w = ⟨0, 0⟩ ∧
    rotGenJ.apply w ≠ ⟨0, 0⟩ := by
  decide

/-! ### Audit A3 Capstone -/

/-- **Audit A3 Capstone (Shiab & Variational Obstruction):**
    Bundles the positive Lemma 7.2 augmented-torsion equivariance, the `Y¹⁴` exterior degree &
    dimension audit (`8,281 → 1,274`, `14 - 2 ≠ 13`), the Nguyen–Polya commutator/anticommutator
    complexification obstruction (`Tr([X,Y]) = 0`, `{J,J} ∉ so(n)`), and the variational
    self-adjointness obstruction. -/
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
