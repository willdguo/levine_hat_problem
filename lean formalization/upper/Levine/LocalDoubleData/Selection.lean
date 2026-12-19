import Levine.LocalDoubleData.R4K52
import Levine.LocalDoubleData.R5K17
import Levine.LocalDoubleData.R6K7

/-! Each leaf couples the exact rank and index to a theorem. A failed
lookup can only leave that row for another part of the graph proof. -/
namespace Levine.LocalDoubleCut

open PhysicalChartRanks SpaceCensus

private structure Row where
  r : ℕ
  k : ℕ
  proof : Checked (Archive.basis r k)

private def entries : CensusTable.Tree Row :=
  (.fork 14
  (.fork 13
  (.leaf ⟨4, 52, R4K52.result⟩)
  (.leaf ⟨5, 17, R5K17.result⟩))
  (.leaf ⟨6, 7, R6K7.result⟩))

private def lookup (r k : ℕ) : Row := entries.get (8192*r+k)

def selected (r k : ℕ) : Bool :=
  let w := lookup r k
  w.r == r && w.k == k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r)) (h : selected r k.val = true) :
    Checked (Archive.basis r k.val) := by
  let w := lookup r k.val
  have hr : w.r = r := beq_iff_eq.mp (Bool.and_eq_true_iff.mp h).1
  have hk : w.k = k.val := beq_iff_eq.mp (Bool.and_eq_true_iff.mp h).2
  have ok : Checked (Archive.basis w.r w.k) := w.proof
  rw [hr,hk] at ok
  exact @ok

end Levine.LocalDoubleCut
