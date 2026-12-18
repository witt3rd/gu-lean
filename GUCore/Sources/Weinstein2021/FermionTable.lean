module

@[expose] public section

/-! Draft p. 52, first table: multiplicity and integer hypercharge only; rows reordered. No branching claim. -/

namespace GUCore.Spin77Branching

/-- Input data (multiplicity, 6Y); identical-charge rows are not inferred from a gauge action. -/
def smGen16 : List (Nat × Int) :=
  [(6, 1), (3, -4), (3, 2), (2, -3), (1, 6), (1, 0)]

end GUCore.Spin77Branching

end
