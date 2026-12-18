module

public import GUCore.Foundations.Signature

@[expose] public section

/-! A1: chosen trace sign and signature arithmetic, not a kinetic spectrum. -/

namespace GUCore.ObserverseSignature

/-- Dimension of the Observerse `Y = Met(X^n)`: `n + n(n + 1)/2`. -/
def observerseDim (n : Nat) : Nat := n + symMatrixDim n

/-- DeWitt supermetric signature on `Sym²(T*X)` for `λ > 1/n` (conformal trace mode flips
    from `+` to `-`, reducing `pos` by `1` and increasing `neg` by `1`). -/
def dewittFiberSig (s : Signature) : Signature :=
  let naive := naiveSym2Sig s
  ⟨naive.pos - 1, naive.neg + 1⟩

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

/-- Generator counts for two chosen signatures; not a count of physical ghosts. -/
theorem spin64_and_spin77_indefinite_killing :
    let g64 : Signature := ⟨6, 4⟩
    let g77 : Signature := ⟨7, 7⟩
    soDim g64.dim = 45 ∧ soCompactGens g64 = 21 ∧ soNonCompactGens g64 = 24 ∧
    soDim g77.dim = 91 ∧ soCompactGens g77 = 42 ∧ soNonCompactGens g77 = 49 ∧
    0 < soNonCompactGens g64 ∧ 0 < soNonCompactGens g77 := by
  decide

/-- A1 arithmetic capstone under the encoded sign choices. -/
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
