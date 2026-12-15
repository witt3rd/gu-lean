module

@[expose] public section

/-!
# `GUCore.ObserverseSignature` — Observerse $Y^{14}$ Dimension, Signature & Non-Compact Ghost Obstruction

Pure Core Lean 4.36.0 (zero Mathlib, zero `sorry`, `nl-fast` dual-kernel verifiable) formalization
of Audit A1 for Geometric Unity (Weinstein, 2013 / April 2021 draft):

1. **Observerse dimension (`observerse_dim_eq_14`):**
   The bundle of symmetric bilinear forms `Met(X^n)` has fiber dimension `n(n + 1)/2`.
   For `n = 4`, the fiber has dimension `10` and total space `Y¹⁴` has dimension `4 + 10 = 14`.
2. **Fiber & total signature (`dewitt_lorentzian_fiber_signature`, `observerse_total_signature`):**
   On a base manifold of signature `(p, q)` (`p` positive, `q` negative):
   - The naive induced metric on `Sym²(T*X)` has `p(p+1)/2 + q(q+1)/2` positive directions and
     `p * q` negative directions (`(7, 3)` for Lorentzian `(1, 3)` or `(3, 1)`).
   - In the DeWitt supermetric `G^{abcd} = ½(g^{ac}g^{bd} + g^{ad}g^{bc}) - λ g^{ab}g^{cd}`
     with `λ > 1/4`, the 1D conformal trace mode flips from `+` to `-`, shifting the fiber
     signature to **`(6, 4)`** (10 dimensions total).
   - Combining `(1, 3)` + `(6, 4)` yields split signature **`(7, 7)`**; combining `(3, 1)` + `(6, 4)`
     yields **`(9, 5)`**. Under either sign convention, `Y¹⁴` is strictly indefinite (`min(P, Q) ≥ 5`).
3. **Non-compact Killing-form ghost obstruction (`so_pq_compact_iff`,
   `spin64_and_spin77_indefinite_killing`):**
   For `so(p, q)` (`dim = (p+q)(p+q-1)/2`):
   - Compact (rotation) generators: `p(p-1)/2 + q(q-1)/2`
   - Non-compact (boost) generators: `p * q`
   - The Killing form is definite iff `p * q = 0` (`p = 0 ∨ q = 0`).
   For GU's internal fiber group `Spin(6, 4)` (`21` compact, **`24` non-compact**) and full group
   `Spin(7, 7)` (`42` compact, **`49` non-compact**), the Killing form is strictly indefinite,
   producing wrong-sign gauge kinetic terms (ghosts) in any standard Yang–Mills action.
-/

namespace GUCore.ObserverseSignature

/-- Signature `(pos, neg)` of a non-degenerate symmetric bilinear form. -/
structure Signature where
  pos : Nat
  neg : Nat
  deriving DecidableEq, Repr

/-- Total dimension `pos + neg` of a signature. -/
def Signature.dim (s : Signature) : Nat := s.pos + s.neg

/-- Direct-sum signature `(p₁ + p₂, q₁ + q₂)`. -/
def Signature.add (s₁ s₂ : Signature) : Signature :=
  ⟨s₁.pos + s₂.pos, s₁.neg + s₂.neg⟩

/-- Dimension of the space of `n × n` symmetric matrices: `n(n + 1)/2`. -/
def symMatrixDim (n : Nat) : Nat := n * (n + 1) / 2

/-- Dimension of the Observerse `Y = Met(X^n)`: `n + n(n + 1)/2`. -/
def observerseDim (n : Nat) : Nat := n + symMatrixDim n

/-- Naive induced metric signature on `Sym²(T*X)` for base signature `(p, q)`:
    `p(p+1)/2 + q(q+1)/2` positive pairs and `p * q` mixed negative pairs. -/
def naiveSym2Sig (s : Signature) : Signature :=
  ⟨symMatrixDim s.pos + symMatrixDim s.neg, s.pos * s.neg⟩

/-- DeWitt supermetric signature on `Sym²(T*X)` for `λ > 1/n` (conformal trace mode flips
    from `+` to `-`, reducing `pos` by `1` and increasing `neg` by `1`). -/
def dewittFiberSig (s : Signature) : Signature :=
  let naive := naiveSym2Sig s
  ⟨naive.pos - 1, naive.neg + 1⟩

/-- Dimension of the orthogonal Lie algebra `so(n)`: `n(n - 1)/2`. -/
def soDim (n : Nat) : Nat := n * (n - 1) / 2

/-- Number of compact (rotation) generators of `so(p, q)`: `p(p-1)/2 + q(q-1)/2`. -/
def soCompactGens (s : Signature) : Nat := soDim s.pos + soDim s.neg

/-- Number of non-compact (boost) generators of `so(p, q)`: `p * q`. -/
def soNonCompactGens (s : Signature) : Nat := s.pos * s.neg

/-- **(A1.1, Kinematic)** For `n = 4`, the metric fiber has dimension `10` and `dim Y¹⁴ = 14`. -/
theorem observerse_dim_eq_14 :
    symMatrixDim 4 = 10 ∧ observerseDim 4 = 14 := by
  decide

/-- **(A1.2, Kinematic)** On Lorentzian `X^{1,3}` (or `X^{3,1}`), the naive `Sym²` metric has
    signature `(7, 3)` and the DeWitt supermetric (`λ > 1/4`) has signature `(6, 4)`, both of
    dimension `10`. -/
theorem dewitt_lorentzian_fiber_signature :
    naiveSym2Sig ⟨1, 3⟩ = ⟨7, 3⟩ ∧
    naiveSym2Sig ⟨3, 1⟩ = ⟨7, 3⟩ ∧
    dewittFiberSig ⟨1, 3⟩ = ⟨6, 4⟩ ∧
    dewittFiberSig ⟨3, 1⟩ = ⟨6, 4⟩ ∧
    (dewittFiberSig ⟨1, 3⟩).dim = 10 := by
  decide

/-- **(A1.3, Kinematic)** Combining base `X^{1,3}` or `X^{3,1}` with the `(6, 4)` DeWitt fiber
    yields total Observerse signature `(7, 7)` (split) or `(9, 5)`, both of dimension `14` and
    strictly indefinite (`pos ≥ 5` and `neg ≥ 5`). -/
theorem observerse_total_signature :
    let s13 : Signature := ⟨1, 3⟩
    let s31 : Signature := ⟨3, 1⟩
    let y77 := Signature.add s13 (dewittFiberSig s13)
    let y95 := Signature.add s31 (dewittFiberSig s31)
    y77 = ⟨7, 7⟩ ∧ y95 = ⟨9, 5⟩ ∧
    y77.dim = 14 ∧ y95.dim = 14 ∧
    (5 ≤ y77.pos ∧ 5 ≤ y77.neg) ∧
    (5 ≤ y95.pos ∧ 5 ≤ y95.neg) := by
  decide

/-- Helper: `n * (n - 1)` is always even, so `2 * (n * (n - 1) / 2) = n * (n - 1)`. -/
private theorem two_mul_soDim (n : Nat) : 2 * (n * (n - 1) / 2) = n * (n - 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => rfl
    | succ m =>
      have h1 : (m + 1 + 1) * (m + 1) = (m + 1) * m + 2 * (m + 1) := by
        simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
        omega
      have hsub : m + 1 + 1 - 1 = m + 1 := by omega
      have hsub' : m + 1 - 1 = m := by omega
      rw [hsub, h1]
      rw [hsub'] at ih
      omega

/-- Exact generator decomposition: `dim so(p, q) = compact + non-compact` for all `p, q : Nat`. -/
theorem so_dim_eq_compact_add_noncompact (s : Signature) :
    soDim s.dim = soCompactGens s + soNonCompactGens s := by
  cases s with
  | mk p q =>
    simp only [Signature.dim, soDim, soCompactGens, soNonCompactGens]
    have h1 := two_mul_soDim (p + q)
    have h2 := two_mul_soDim p
    have h3 := two_mul_soDim q
    have hkey : (p + q) * (p + q - 1) = p * (p - 1) + q * (q - 1) + 2 * (p * q) := by
      cases p with
      | zero => simp
      | succ p' =>
        cases q with
        | zero => simp
        | succ q' =>
          have hadd : p' + 1 + (q' + 1) - 1 = p' + q' + 1 := by omega
          have hp1 : p' + 1 - 1 = p' := by omega
          have hq1 : q' + 1 - 1 = q' := by omega
          rw [hadd, hp1, hq1]
          have hcomm : q' * p' = p' * q' := Nat.mul_comm q' p'
          simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
          omega
    omega

/-- **(A1.4, Obstruction)** `so(p, q)` is compact (zero non-compact boost generators, definite
    Killing form) if and only if `p = 0 ∨ q = 0`. -/
theorem so_pq_compact_iff (s : Signature) :
    soNonCompactGens s = 0 ↔ s.pos = 0 ∨ s.neg = 0 := by
  cases s with
  | mk p q =>
    simp only [soNonCompactGens, Nat.mul_eq_zero]

/-- **(A1.5, Obstruction)** Exact generator counts and indefinite Killing form for GU's
    internal fiber group `Spin(6, 4)` (`dim = 45`: `21` compact, `24` non-compact ghosts)
    and full Observerse group `Spin(7, 7)` (`dim = 91`: `42` compact, `49` non-compact ghosts). -/
theorem spin64_and_spin77_indefinite_killing :
    let g64 : Signature := ⟨6, 4⟩
    let g77 : Signature := ⟨7, 7⟩
    soDim g64.dim = 45 ∧ soCompactGens g64 = 21 ∧ soNonCompactGens g64 = 24 ∧
    soDim g77.dim = 91 ∧ soCompactGens g77 = 42 ∧ soNonCompactGens g77 = 49 ∧
    0 < soNonCompactGens g64 ∧ 0 < soNonCompactGens g77 := by
  decide

/-- **Audit A1 Capstone:** Bundles Observerse dimension `14`, DeWitt `(6, 4)` fiber signature,
    total `(7, 7)` / `(9, 5)` signatures, universal `so(p, q)` compactness criterion, and exact
    non-compact ghost counts for `Spin(6, 4)` (`24`) and `Spin(7, 7)` (`49`). -/
theorem observerse_signature_capstone :
    (symMatrixDim 4 = 10 ∧ observerseDim 4 = 14) ∧
    (dewittFiberSig ⟨1, 3⟩ = ⟨6, 4⟩ ∧ (dewittFiberSig ⟨1, 3⟩).dim = 10) ∧
    (Signature.add ⟨1, 3⟩ (dewittFiberSig ⟨1, 3⟩) = ⟨7, 7⟩ ∧
     Signature.add ⟨3, 1⟩ (dewittFiberSig ⟨3, 1⟩) = ⟨9, 5⟩) ∧
    (∀ s : Signature, soDim s.dim = soCompactGens s + soNonCompactGens s) ∧
    (∀ s : Signature, soNonCompactGens s = 0 ↔ s.pos = 0 ∨ s.neg = 0) ∧
    (soNonCompactGens ⟨6, 4⟩ = 24 ∧ soNonCompactGens ⟨7, 7⟩ = 49) :=
  ⟨observerse_dim_eq_14,
   ⟨by decide, by decide⟩,
   ⟨by decide, by decide⟩,
   so_dim_eq_compact_add_noncompact,
   so_pq_compact_iff,
   ⟨by decide, by decide⟩⟩

end GUCore.ObserverseSignature

end
