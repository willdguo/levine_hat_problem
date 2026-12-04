import Levine.SevenProductPacked
import Levine.CutSpace

/-! Expand the bits of an incidence mask into the base used for parallel
integer comparisons. This reads one bit per entry and needs no matrix of
packed integer literals. -/
namespace Levine.ChartPackedColumns

open SevenProduct CutSpace

def spread : ℕ → ℕ → ℤ
  | 0, _ => 0
  | n+1, z => indicator (z.testBit 0) + (Packed.wordBase : ℤ) * spread n (z / 2)

theorem spread_eq (n z : ℕ) :
    spread n z = Packed.vector (fun x : Fin n => indicator (z.testBit x.val)) := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih =>
    simp only [spread, Packed.vector, List.ofFn_succ, Packed.packed]
    rw [ih]
    unfold Packed.vector
    simp only [Nat.testBit_div_two, Fin.val_succ, Fin.val_zero]

end Levine.ChartPackedColumns
