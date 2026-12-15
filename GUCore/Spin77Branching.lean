module

@[expose] public section

/-!
# `GUCore.Spin77Branching` — `Spin(14)` / `Spin(7,7)` Weyl Spinor & Generation Accounting

Pure Core Lean 4.36.0 (zero Mathlib, zero `sorry`, `nl-fast` dual-kernel verifiable) formalization
of Audit A2 for Geometric Unity (Weinstein, 2013 / April 2021 draft):

1. **Dirac & Weyl spinor dimensions (`spin14_weyl_dim_eq_64`):**
   In even dimension `d = 2k`, the Dirac spinor has dimension `2^k` and splits into two chiral
   Weyl half-spinors `S^+` and `S^-` of dimension `2^(k - 1)`. For `d = 14` (`k = 7`),
   `dim(Dirac) = 128` and `dim(S^+) = dim(S^-) = 64`.
2. **`Spin(14) ⊃ Spin(10) × Spin(4)` branching (`spin14_to_spin10_spin4_branching`):**
   Under `Spin(14) ⊃ Spin(10) × Spin(4)` (or `Spin(7,7) ⊃ Spin(6,4) × Spin(1,3)`),
   the 64-dimensional Weyl spinor `S^+` decomposes as:
   `64 = (16, 2_L) ⊕ (16̄, 2_R)` (`16 * 2 + 16 * 2 = 64`).
3. **Standard Model 16-plet decomposition (`so10_16_sm_decomposition`):**
   One `Spin(10)` spinor `16` decomposes under `SU(5) ⊃ SU(3)_C × SU(2)_L × U(1)_Y` as
   `10 ⊕ 5̄ ⊕ 1 = (6 + 3 + 1) + (3 + 2) + 1 = 16` (1 complete SM generation + `ν_R`),
   with exact `U(1)_Y` anomaly cancellation (`∑ Y = 0` and `∑ Y³ = 0`).
4. **Mirror-doubling & 3-generation obstruction (`single_weyl_64_not_three_generations`):**
   A single 64-dim Weyl spinor `S^+(Y¹⁴)` contains **1** left-handed SM generation (`16 × 2_L = 32`
   components) plus **1** opposite-chirality mirror ("impostor") generation (`16̄ × 2_R = 32`
   components) — strictly fewer than 3 chiral SM generations (`3 × 16 = 48` left-handed Weyl
   states, or `96` 2-component spinor entries), and automatically vector-like unless mirror states
   are decoupled by an unspecified Level-2 mechanism.
-/

namespace GUCore.Spin77Branching

/-- Complex dimension of the Dirac spinor in even dimension `d = 2k`: `2^k`. -/
def diracDimEven (k : Nat) : Nat := 2 ^ k

/-- Complex dimension of each Weyl half-spinor `S^+` or `S^-` in dimension `2k` (`k ≥ 1`): `2^(k - 1)`. -/
def weylDimEven (k : Nat) : Nat := 2 ^ (k - 1)

/-- For all `k ≥ 1`, `dim(Dirac) = dim(S^+) + dim(S^-)`. -/
theorem dirac_eq_two_weyl (k : Nat) (hk : 1 ≤ k) :
    diracDimEven k = weylDimEven k + weylDimEven k := by
  simp only [diracDimEven, weylDimEven]
  cases k with
  | zero => omega
  | succ m =>
    simp only [Nat.add_sub_cancel, Nat.pow_succ]
    omega

/-- **(A2.1, Kinematic)** For `d = 14` (`k = 7`), `dim(Dirac) = 128` and `dim(S^+) = dim(S^-) = 64`.
    For `Spin(10)` (`k = 5`), `dim(S^+) = 16`; for `Spin(4)` (`k = 2`), `dim(S^+) = 2`. -/
theorem spin14_weyl_dim_eq_64 :
    diracDimEven 7 = 128 ∧
    weylDimEven 7 = 64 ∧
    weylDimEven 5 = 16 ∧
    weylDimEven 2 = 2 := by
  decide

/-- **(A2.2, Kinematic)** Exact `Spin(14) ⊃ Spin(10) × Spin(4)` Weyl branching identity:
    `64 = (16, 2_L) ⊕ (16̄, 2_R)`. -/
theorem spin14_to_spin10_spin4_branching :
    weylDimEven 7 = weylDimEven 5 * weylDimEven 2 + weylDimEven 5 * weylDimEven 2 := by
  decide

/-- One `SO(10)` 16-plet under `SU(3)_C × SU(2)_L × U(1)_Y` (multiplicity, `6 * Y` integer).
    Entries: `Q_L (6, +1)`, `u_R^c (3, -4)`, `d_R^c (3, +2)`, `L_L (2, -3)`,
    `e_R^c (1, +6)`, `ν_R^c (1, 0)`. -/
def smGen16 : List (Nat × Int) :=
  [(6, 1), (3, -4), (3, 2), (2, -3), (1, 6), (1, 0)]

/-- Total Weyl multiplicity of a representation list. -/
def totalStates (rep : List (Nat × Int)) : Nat :=
  rep.foldl (fun acc p => acc + p.1) 0

/-- Linear `U(1)_Y` trace `∑ mult · (6Y)` (gravitational-hypercharge anomaly). -/
def traceY (rep : List (Nat × Int)) : Int :=
  rep.foldl (fun acc p => acc + (p.1 : Int) * p.2) 0

/-- Cubic `U(1)_Y` trace `∑ mult · (6Y)³` (pure hypercharge cubic anomaly). -/
def traceY3 (rep : List (Nat × Int)) : Int :=
  rep.foldl (fun acc p => acc + (p.1 : Int) * p.2 * p.2 * p.2) 0

/-- **(A2.3, Kinematic)** One `Spin(10)` 16-plet accounts for `16` left-handed Weyl fermions
    (`10 ⊕ 5̄ ⊕ 1`) with exact gravitational (`∑ Y = 0`) and cubic (`∑ Y³ = 0`) anomaly
    cancellation. -/
theorem so10_16_sm_decomposition :
    totalStates smGen16 = 16 ∧
    traceY smGen16 = 0 ∧
    traceY3 smGen16 = 0 := by
  decide

/-- **(A2.4, Obstruction)** Single-Weyl mirror doubling vs. 3 Standard Model generations:
    - Left-handed SM content inside `S^+(Y¹⁴)` is `1` generation (`16` Weyl states, `32` spinor
      components), equal to its opposite-chirality mirror (`16̄`, `32` spinor components), so the
      net chiral index `N_L - N_R = 16 - 16 = 0` (vector-like in 4D before extra breaking).
    - Three chiral SM generations require `3 × 16 = 48` left-handed Weyl states (`96` spinor
      components), strictly exceeding the `16` left-handed states (`32` components) in `S^+(Y¹⁴)`
      and even exceeding the entire `64`-dim Weyl spinor when counting 2-component spinors. -/
theorem single_weyl_64_not_three_generations :
    let nL : Nat := weylDimEven 5
    let nR : Nat := weylDimEven 5
    let sm3Gens : Nat := 3 * weylDimEven 5
    (nL : Int) - (nR : Int) = 0 ∧
    nL * weylDimEven 2 + nR * weylDimEven 2 = weylDimEven 7 ∧
    nL < sm3Gens ∧
    weylDimEven 7 < sm3Gens * weylDimEven 2 := by
  decide

/-- **Audit A2 Capstone:** Bundles `Spin(14)` 64-dim Weyl dimension, `Spin(10) × Spin(4)`
    branching, `SO(10)` 16-plet SM anomaly cancellation, and the single-Weyl mirror-doubling /
    3-generation obstruction. -/
theorem spin77_branching_capstone :
    (∀ k : Nat, 1 ≤ k → diracDimEven k = weylDimEven k + weylDimEven k) ∧
    (diracDimEven 7 = 128 ∧ weylDimEven 7 = 64 ∧ weylDimEven 5 = 16 ∧ weylDimEven 2 = 2) ∧
    (weylDimEven 7 = weylDimEven 5 * weylDimEven 2 + weylDimEven 5 * weylDimEven 2) ∧
    (totalStates smGen16 = 16 ∧ traceY smGen16 = 0 ∧ traceY3 smGen16 = 0) ∧
    (((weylDimEven 5 : Int) - (weylDimEven 5 : Int) = 0) ∧
     weylDimEven 5 < 3 * weylDimEven 5 ∧
     weylDimEven 7 < (3 * weylDimEven 5) * weylDimEven 2) :=
  ⟨dirac_eq_two_weyl,
   spin14_weyl_dim_eq_64,
   spin14_to_spin10_spin4_branching,
   so10_16_sm_decomposition,
   ⟨by decide, by decide, by decide⟩⟩

end GUCore.Spin77Branching

end
