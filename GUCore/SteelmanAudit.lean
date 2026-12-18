module

public import GUCore.Spin77Branching
public import GUCore.ShiabAudit

@[expose] public section

/-!
# `GUCore.SteelmanAudit` — Audit A4: Steelman Tests of GU's Strongest Escape Hatches

Pure Core Lean 4.37.0 (zero Mathlib, zero `sorry`, zero `Classical.choice`, `nl-fast` dual-kernel
verifiable) formalization of Audit A4 for Geometric Unity (Weinstein, April 1, 2021 draft, §§8–11).
Rather than testing strawmen, this module evaluates GU's three strongest algebraic escape hatches
on their own terms:

1. **Rarita–Schwinger Direct-Sum Identity & 2+1 Generation Accounting (§11.1–11.2, Eq. 11.1–11.3):**
   - **POSITIVE (`rarita_schwinger_direct_sum_dim`):** For all `u, v ≥ 1` and spinor dimensions
     `sU, sV`, the pure Rarita–Schwinger dimension `R(W) = (dim W - 1) · dim S(W)` satisfies
     Weinstein's exact direct-sum decomposition (Eq. 11.3):
     `R(U ⊕ V) = R(U) ⊗ S(V) ⊕ S(U) ⊗ R(V) ⊕ S(U) ⊗ S(V)`.
   - **POSITIVE (`gu_rarita_schwinger_832_split`):** Applying `rarita_schwinger_direct_sum_dim` to
     both chiral summands of `S⁺(Y¹⁴) = (S⁺(U⁴) ⊗ S⁺(V¹⁰)) ⊕ (S⁻(U⁴) ⊗ S⁻(V¹⁰))` (`dim = 32 + 32 = 64`),
     `Ω¹(S) = 14 × 64 = 896 = 64 + 832`, and `R(Y¹⁴) = 832` splits cleanly as
     `192` (`R⁻(U⁴) ⊗ S⁺(V¹⁰) ⊕ R⁺(U⁴) ⊗ S⁻(V¹⁰)`, 4D spin-3/2)
     + `576` (`S⁺(U⁴) ⊗ R⁻(V¹⁰) ⊕ S⁻(U⁴) ⊗ R⁺(V¹⁰)`, 4D spin-1/2 in the `144` of `Spin(10)`)
     + **`64`** (a genuine second copy of `S(Y¹⁴)`, Weinstein's "2 true families").
   - **OBSTRUCTED (`gu_two_plus_one_exotic_and_vectorlike`):** Both true copies (`64 + 64 = 128`)
     remain strictly vector-like in 4D (`N_L = N_R = 32`), the `S(U⁴) ⊗ R(V¹⁰)` "impostor" sector
     sits in `dim R(V¹⁰) = 9 × 16 = 144 ≠ 16` of `Spin(10)` (`576 = 2 × 2 × 144` vector-like
     components), alongside `192` 4D spin-3/2 components whose decoupling is unspecified at Level 1.
2. **Real Skew-Projection Escape Hatch for the Shiab Anticommutator (§8.1):**
   - **GENERAL (`StarRing.skewPart_is_skew`, `StarRing.skewPart_anticomm_skew_eq_zero`):** For
     *any* associative ring with anti-involution `adj` (modeling `X† = η⁻¹ Xᵀ η` on `Mat_n(ℝ)` for
     all dimensions `n` and signatures `(p, q)`, including `so(6, 4)` and `so(7, 7)`):
     - `skewPart M = M - M†` is always skew-adjoint (`∈ so(p, q)`), avoiding complexification.
     - For ALL skew-adjoint `X, Y ∈ so(p, q)`, `skewPart({X, Y}) = 0` identically — projecting the
       anticommutator back onto `so(p, q)` annihilates it completely.
   - Witnessed constructively on both Euclidean `so(2)` (`mat2StarRing`) and indefinite `so(1, 1)`
     (`mat2IndefStarRing`, boost generator `boostGenK`).
3. **Cubic Swerve Action Weights & Self-Adjointness Gate (§9, Eq. 9.4):**
   - **POSITIVE (`swerve_cubic_scalar_derivative`):** Constructively (no `Classical.choice`), in a
     1D / self-adjoint model, the integer-cleared cubic Swerve polynomial
     `I(T) = 6 F₀ T + 3 (c₁ + κ₁) T² + c₂ T³` has exact first-order expansion
     `I(T + s) - I(T) = s · 6(F₀ + (c₁ + κ₁) T + (1/2) c₂ T²) + O(s²)`, confirming that
     Weinstein's `(1, 1/2, 1/6)` Chern–Simons-like weight structure recovers curvature `F(T) + κ₁ T`
     in the self-adjoint case.
   - **OBSTRUCTED (`swerve_self_adjoint_iff`, `swerve_variation_self_adjoint_iff`,
     `swerve_self_adjoint_obstruction_witness`):** In multi-component form, the first variation
     `⟨α, S(T)⟩ + ⟨T, S(α)⟩` equals `2 ⟨α, S(T)⟩` (equivalently `(S + Sᵀ) T = 2 S T`) for all `T, α`
     **if and only if** `Sᵀ = S` (witnessed by `rotGenJ`).
-/

namespace GUCore.SteelmanAudit

open GUCore.Spin77Branching
open GUCore.ShiabAudit

/-! ### 1. Rarita–Schwinger Direct-Sum Identity & 2+1 Generation Accounting (§11.1–11.2) -/

/-- Pure Rarita–Schwinger dimension `dim R(W) = (dim W - 1) · dim S(W)` from `W ⊗ S = S ⊕ R`. -/
def raritaDim (dW sW : Nat) : Nat := (dW - 1) * sW

/-- **(A4.1, Positive — Weinstein Eq. 11.3)** Exact Rarita–Schwinger direct-sum identity:
    for all `u, v ≥ 1` and spinor dimensions `sU, sV`,
    `dim R(U ⊕ V) = dim(R(U) ⊗ S(V)) + dim(S(U) ⊗ R(V)) + dim(S(U) ⊗ S(V))`. -/
theorem rarita_schwinger_direct_sum_dim (u v sU sV : Nat) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    raritaDim (u + v) (sU * sV) =
      raritaDim u sU * sV + sU * raritaDim v sV + sU * sV := by
  simp only [raritaDim]
  cases u with
  | zero => omega
  | succ u' =>
    cases v with
    | zero => omega
    | succ v' =>
      have h1 : u' + 1 + (v' + 1) - 1 = u' + v' + 1 := by omega
      have h2 : u' + 1 - 1 = u' := by omega
      have h3 : v' + 1 - 1 = v' := by omega
      rw [h1, h2, h3]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm]

/-- **(A4.2, Positive — Weinstein §11.2)** On `Y¹⁴ = U⁴ ⊕ V¹⁰` with
    `S⁺(Y¹⁴) = (S⁺(U⁴) ⊗ S⁺(V¹⁰)) ⊕ (S⁻(U⁴) ⊗ S⁻(V¹⁰))` (`dim = 32 + 32 = 64`):
    - Each chiral summand (`sU = 2`, `sV = 16`) obeys `rarita_schwinger_direct_sum_dim`:
      `416 = 96 + 288 + 32`.
    - Summing both chiral summands gives `Ω¹(S⁺) = 14 × 64 = 896 = 64 + 832`, and
      `R(Y¹⁴) = 832` splits cleanly as `192` (`R(U⁴) ⊗ S(V¹⁰)`) + `576` (`S(U⁴) ⊗ R(V¹⁰)`)
      + **`64`** (a genuine second copy of `S(Y¹⁴)`). -/
theorem gu_rarita_schwinger_832_split :
    let sU := weylDimEven 2
    let sV := weylDimEven 5
    let rSpin32 := 2 * (raritaDim 4 sU * sV)
    let rExotic := 2 * (sU * raritaDim 10 sV)
    let secondCopy := 2 * (sU * sV)
    14 * weylDimEven 7 = weylDimEven 7 + raritaDim 14 (weylDimEven 7) ∧
    raritaDim 14 (weylDimEven 7) = 2 * raritaDim (4 + 10) (sU * sV) ∧
    rSpin32 = 192 ∧
    rExotic = 576 ∧
    secondCopy = weylDimEven 7 ∧
    raritaDim 14 (weylDimEven 7) = rSpin32 + rExotic + secondCopy ∧
    rSpin32 + rExotic + secondCopy = 832 := by
  dsimp only
  have hChiral := rarita_schwinger_direct_sum_dim 4 10 (weylDimEven 2) (weylDimEven 5) (by omega) (by omega)
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  have hDouble : raritaDim 14 (weylDimEven 7) = 2 * raritaDim (4 + 10) (weylDimEven 2 * weylDimEven 5) := by
    decide
  rw [hDouble, hChiral]
  omega

/-- **(A4.3, Obstruction — 2+1 Exotic & Vector-Like Count)**
    - Combining `ν ∈ Ω⁰(S⁺)` (`16_L ⊕ 16̄_R`) and the genuine 2nd `S(Y¹⁴)` copy inside `ζ ∈ Ω¹(S⁺)`
      (`16_L ⊕ 16̄_R`) yields `2` true copies (`128` components), strictly vector-like in 4D:
      `N_L = 16 + 16 = 32`, `N_R = 16 + 16 = 32`, net chiral index `N_L - N_R = 0`.
    - In the `S(U⁴) ⊗ R(V¹⁰)` sector, the internal `Spin(10)` Rarita–Schwinger multiplet has
      dimension `9 × 16 = 144 ≠ 16` (exotic `144`, not a third SM `16`), contributing `576`
      vector-like 4D spin-1/2 components (`144` left + `144` right, each 2-component).
    - The `R(U⁴) ⊗ S(V¹⁰)` sector contributes `192` 4D spin-3/2 components (`6 × 16` left +
      `6 × 16` right). -/
theorem gu_two_plus_one_exotic_and_vectorlike :
    let nuL : Nat := weylDimEven 5
    let nuR : Nat := weylDimEven 5
    let zeta2L : Nat := weylDimEven 5
    let zeta2R : Nat := weylDimEven 5
    let spin10Rarita : Nat := raritaDim 10 (weylDimEven 5)
    let rSpin32 : Nat := 2 * (raritaDim 4 (weylDimEven 2) * weylDimEven 5)
    let rExotic : Nat := 2 * (weylDimEven 2 * spin10Rarita)
    ((nuL + zeta2L : Nat) : Int) - ((nuR + zeta2R : Nat) : Int) = 0 ∧
    (nuL + zeta2L) * weylDimEven 2 + (nuR + zeta2R) * weylDimEven 2 = 2 * weylDimEven 7 ∧
    spin10Rarita = 144 ∧
    spin10Rarita ≠ weylDimEven 5 ∧
    rExotic = 576 ∧
    rExotic = spin10Rarita * weylDimEven 2 + spin10Rarita * weylDimEven 2 ∧
    rSpin32 = 192 := by
  decide

/-! ### 2. Real Skew-Projection Escape Hatch for `so(p, q)` (§8.1) -/

/-- Minimal algebraic interface for an associative ring with an anti-involution `adj`,
    modeling `X† = η⁻¹ Xᵀ η` on `Mat_n(ℝ)` for arbitrary dimension `n` and signature `(p, q)`
    (including `so(6, 4)` and `so(7, 7)`). -/
structure StarRing (R : Type) where
  zero : R
  add : R → R → R
  sub : R → R → R
  neg : R → R
  mul : R → R → R
  adj : R → R
  sub_self : ∀ x, sub x x = zero
  neg_sub : ∀ x y, neg (sub x y) = sub y x
  adj_add : ∀ x y, adj (add x y) = add (adj x) (adj y)
  adj_sub : ∀ x y, adj (sub x y) = sub (adj x) (adj y)
  adj_mul : ∀ x y, adj (mul x y) = mul (adj y) (adj x)
  adj_adj : ∀ x, adj (adj x) = x
  mul_neg_neg : ∀ x y, mul (neg x) (neg y) = mul x y
  add_comm : ∀ x y, add x y = add y x

/-- Twice the skew-adjoint projection in a `StarRing`: `skewPart x = x - x†`. -/
def StarRing.skewPart {R : Type} (S : StarRing R) (x : R) : R := S.sub x (S.adj x)

/-- Anticommutator `{x, y} = x y + y x` in a `StarRing`. -/
def StarRing.anticomm {R : Type} (S : StarRing R) (x y : R) : R := S.add (S.mul x y) (S.mul y x)

/-- Skew-adjoint predicate `x† = -x` (`x ∈ so(p, q)`). -/
def StarRing.IsSkew {R : Type} (S : StarRing R) (x : R) : Prop := S.adj x = S.neg x

/-- Self-adjoint predicate `x† = x`. -/
def StarRing.IsSym {R : Type} (S : StarRing R) (x : R) : Prop := S.adj x = x

/-- **(A4.4a, Positive — Arbitrary `so(p, q)`)** In any `StarRing`, `skewPart x = x - x†`
    is always skew-adjoint (`∈ so(p, q)`), staying strictly real without complexifying. -/
theorem StarRing.skewPart_is_skew {R : Type} (S : StarRing R) (x : R) :
    S.IsSkew (S.skewPart x) := by
  simp only [StarRing.IsSkew, StarRing.skewPart]
  rw [S.adj_sub, S.adj_adj, S.neg_sub]

/-- In any `StarRing`, the anticommutator `{x, y}` of two skew-adjoint elements is self-adjoint. -/
theorem StarRing.anticomm_skew_is_sym {R : Type} (S : StarRing R) (x y : R)
    (hx : S.IsSkew x) (hy : S.IsSkew y) : S.IsSym (S.anticomm x y) := by
  simp only [StarRing.IsSym, StarRing.anticomm]
  rw [S.adj_add, S.adj_mul, S.adj_mul, hx, hy, S.mul_neg_neg, S.mul_neg_neg, S.add_comm]

/-- In any `StarRing`, the skew-adjoint projection of any self-adjoint element is zero. -/
theorem StarRing.skewPart_of_sym {R : Type} (S : StarRing R) (x : R) (hx : S.IsSym x) :
    S.skewPart x = S.zero := by
  simp only [StarRing.skewPart]
  rw [hx, S.sub_self]

/-- **(A4.4b, Obstruction — Arbitrary `so(p, q)`)** For ALL skew-adjoint `x, y ∈ so(p, q)`
    in any dimension `n` and signature `(p, q)`, the skew-adjoint projection of their
    anticommutator vanishes identically: `skewPart({x, y}) = 0`. Thus real projection onto
    `so(p, q)` annihilates the anticommutator term in Eq. (8.1). -/
theorem StarRing.skewPart_anticomm_skew_eq_zero {R : Type} (S : StarRing R) (x y : R)
    (hx : S.IsSkew x) (hy : S.IsSkew y) :
    S.skewPart (S.anticomm x y) = S.zero :=
  S.skewPart_of_sym (S.anticomm x y) (S.anticomm_skew_is_sym x y hx hy)

/-- Zero `2 × 2` matrix. -/
def mat2Zero : Mat2 := ⟨0, 0, 0, 0⟩

/-- Twice the skew-symmetric projection of a `2 × 2` matrix: `skewPart M = M - Mᵀ`. -/
def skewPart (M : Mat2) : Mat2 := Mat2.sub M M.transpose

/-- Non-vacuity witness 1 for `StarRing`: Euclidean `Mat2` (`so(2)`) with ordinary transpose. -/
def mat2StarRing : StarRing Mat2 where
  zero := mat2Zero
  add := Mat2.add
  sub := Mat2.sub
  neg := Mat2.neg
  mul := Mat2.mul
  adj := Mat2.transpose
  sub_self := fun X => by
    cases X; simp only [Mat2.sub, mat2Zero, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩
  neg_sub := fun X Y => by
    cases X; cases Y; simp only [Mat2.neg, Mat2.sub, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩
  adj_add := fun X Y => by cases X; cases Y; rfl
  adj_sub := fun X Y => by cases X; cases Y; rfl
  adj_mul := fun X Y => by
    cases X with | mk x11 x12 x21 x22 =>
    cases Y with | mk y11 y12 y21 y22 =>
    simp only [Mat2.transpose, Mat2.mul, Mat2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [Int.mul_comm x11 y11, Int.mul_comm x12 y21]
    · rw [Int.mul_comm x21 y11, Int.mul_comm x22 y21]
    · rw [Int.mul_comm x11 y12, Int.mul_comm x12 y22]
    · rw [Int.mul_comm x21 y12, Int.mul_comm x22 y22]
  adj_adj := fun X => by cases X; rfl
  mul_neg_neg := fun X Y => by
    cases X; cases Y
    simp only [Mat2.mul, Mat2.neg, Int.neg_mul, Int.mul_neg, Int.neg_neg]
  add_comm := fun X Y => by
    cases X; cases Y; simp only [Mat2.add, Mat2.mk.injEq]; exact ⟨by omega, by omega, by omega, by omega⟩

/-- Indefinite-signature adjoint `X† = η⁻¹ Xᵀ η` for `η = diag(1, -1)` (modeling `so(1, 1)`). -/
def Mat2.indefAdj (X : Mat2) : Mat2 := ⟨X.a11, -X.a21, -X.a12, X.a22⟩

/-- Non-vacuity witness 2 for `StarRing`: indefinite-signature `Mat2` (`so(1, 1)`). -/
def mat2IndefStarRing : StarRing Mat2 where
  zero := mat2Zero
  add := Mat2.add
  sub := Mat2.sub
  neg := Mat2.neg
  mul := Mat2.mul
  adj := Mat2.indefAdj
  sub_self := mat2StarRing.sub_self
  neg_sub := mat2StarRing.neg_sub
  adj_add := fun X Y => by
    cases X; cases Y; simp only [Mat2.indefAdj, Mat2.add, Mat2.mk.injEq]; exact ⟨trivial, by omega, by omega, trivial⟩
  adj_sub := fun X Y => by
    cases X; cases Y; simp only [Mat2.indefAdj, Mat2.sub, Mat2.mk.injEq]; exact ⟨trivial, by omega, by omega, trivial⟩
  adj_mul := fun X Y => by
    cases X with | mk x11 x12 x21 x22 =>
    cases Y with | mk y11 y12 y21 y22 =>
    simp only [Mat2.indefAdj, Mat2.mul, Mat2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      rw [Int.mul_comm x11 y11, Int.mul_comm x12 y21]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_add]
      rw [Int.mul_comm x21 y11, Int.mul_comm x22 y21]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_add]
      rw [Int.mul_comm x11 y12, Int.mul_comm x12 y22]
    · simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      rw [Int.mul_comm x21 y12, Int.mul_comm x22 y22]
  adj_adj := fun X => by
    cases X; simp only [Mat2.indefAdj, Int.neg_neg]
  mul_neg_neg := mat2StarRing.mul_neg_neg
  add_comm := mat2StarRing.add_comm

/-- Standard boost generator `K = [[0, 1], [1, 0]] ∈ so(1, 1) ⊂ so(p, q)` (`p, q ≥ 1`). -/
def boostGenK : Mat2 := ⟨0, 1, 1, 0⟩

/-- Concrete Euclidean `Mat2` specialization of `StarRing.skewPart_is_skew`. -/
theorem skewPart_is_skew (M : Mat2) : (skewPart M).IsSkew :=
  mat2StarRing.skewPart_is_skew M

/-- Concrete Euclidean `Mat2` specialization of `StarRing.skewPart_anticomm_skew_eq_zero`. -/
theorem skewPart_anticomm_skew_eq_zero (X Y : Mat2) (hX : X.IsSkew) (hY : Y.IsSkew) :
    skewPart (Mat2.anticomm X Y) = mat2Zero :=
  mat2StarRing.skewPart_anticomm_skew_eq_zero X Y hX hY

/-- Indefinite-signature `so(1, 1)` witness: boost generator `K` is `η`-skew (`K† = -K`),
    `{K, K} = 2 I₂ ≠ 0`, yet `skewPart({K, K}) = 0`. -/
theorem indef_boost_anticomm_projection_zero :
    mat2IndefStarRing.IsSkew boostGenK ∧
    mat2IndefStarRing.anticomm boostGenK boostGenK ≠ mat2Zero ∧
    mat2IndefStarRing.skewPart (mat2IndefStarRing.anticomm boostGenK boostGenK) = mat2Zero := by
  have hK : mat2IndefStarRing.IsSkew boostGenK := rfl
  refine ⟨hK, by decide, ?_⟩
  exact mat2IndefStarRing.skewPart_anticomm_skew_eq_zero boostGenK boostGenK hK hK

/-! ### 3. Cubic Swerve Action Weights & Self-Adjointness Gate (§9, Eq. 9.4) -/

/-- Integer-cleared 1D cubic Swerve action `I(T) = 6 F₀ T + 3 (c₁ + κ₁) T² + c₂ T³`,
    representing `6 · (T · (F₀ + (1/2) c₁ T + (1/6) c₂ T² + (1/2) κ₁ T))`. -/
def swerveCubic1D (F0 c1 c2 k1 T : Int) : Int :=
  6 * F0 * T + 3 * (c1 + k1) * T * T + c2 * T * T * T

/-- Formal polynomial derivative `dI/dT` (coefficient of `s` in `I(T + s)`). -/
def swerveCubic1DDeriv (F0 c1 c2 k1 T : Int) : Int :=
  6 * F0 + 6 * (c1 + k1) * T + 3 * c2 * T * T

/-- **(A4.5a, Positive — Chern–Simons-Like Weight Structure)** Constructively (zero
    `Classical.choice`), in the 1D / self-adjoint case, the `(1, 1/2, 1/6)` cubic Swerve
    polynomial has exact first-order expansion
    `I(T + s) - I(T) = s · 6(F₀ + c₁ T + (1/2) c₂ T² + κ₁ T) + O(s²)`,
    confirming that Weinstein's `(1, 1/2, 1/3)`-style integration trick recovers curvature
    `F(T) + κ₁ T` in the self-adjoint case. -/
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

/-! ### Audit A4 Capstone -/

/-- **Audit A4 Capstone (Steelman Audit):**
    Bundles all three steelman tests — giving GU full credit where the algebra holds
    (Eq. 11.3 Rarita–Schwinger identity, `832 = 192 + 576 + 64` 2nd true family, real
    `skewPart ∈ so(p, q)` for any `StarRing`, and constructive 1D cubic Swerve derivative)
    while certifying the exact remaining obstructions (`144 ≠ 16` exotic `Spin(10)` rep +
    vector-like `N_L = N_R` + `192` spin-3/2, `skewPart({X, Y}) = 0` for all `so(p, q)`,
    and `Sᵀ = S` necessity for the Swerve variation witnessed by `rotGenJ`). -/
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
