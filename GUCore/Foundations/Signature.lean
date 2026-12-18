module

@[expose] public section

/-! Signature and generator counts; no assertions about propagating modes. -/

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

/-- Naive induced metric signature on `Sym²(T*X)` for base signature `(p, q)`:
    `p(p+1)/2 + q(q+1)/2` positive pairs and `p * q` mixed negative pairs. -/
def naiveSym2Sig (s : Signature) : Signature :=
  ⟨symMatrixDim s.pos + symMatrixDim s.neg, s.pos * s.neg⟩

/-- Dimension of the orthogonal Lie algebra `so(n)`: `n(n - 1)/2`. -/
def soDim (n : Nat) : Nat := n * (n - 1) / 2

/-- Number of compact (rotation) generators of `so(p, q)`: `p(p-1)/2 + q(q-1)/2`. -/
def soCompactGens (s : Signature) : Nat := soDim s.pos + soDim s.neg

/-- Number of non-compact (boost) generators of `so(p, q)`: `p * q`. -/
def soNonCompactGens (s : Signature) : Nat := s.pos * s.neg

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

/-- The count p*q vanishes exactly when one factor is zero. -/
theorem so_pq_compact_iff (s : Signature) :
    soNonCompactGens s = 0 ↔ s.pos = 0 ∨ s.neg = 0 := by
  cases s with
  | mk p q =>
    simp only [soNonCompactGens, Nat.mul_eq_zero]

end GUCore.ObserverseSignature

end
