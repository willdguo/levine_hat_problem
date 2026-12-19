import Levine.LocalDoubleData.R5Batch1
import Levine.LocalDoubleData.R6Batch1
import Levine.LocalDoubleData.R4K52
import Levine.LocalDoubleData.R4K1949
import Levine.LocalDoubleData.R5K17
import Levine.LocalDoubleData.R6K7
import Levine.LocalDoubleData.R6K12
import Levine.LocalDoubleData.R6K94
import Levine.LocalDoubleData.R6K107
import Levine.LocalDoubleData.R6K125
import Levine.LocalDoubleData.R6K297
import Levine.LocalDoubleData.R6K436
import Levine.LocalDoubleData.R6K474
import Levine.LocalDoubleData.R6K479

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
  (.fork 10
  (.leaf ⟨4, 52, R4K52.result⟩)
  (.leaf ⟨4, 1949, R4K1949.result⟩))
  (.fork 12
  (.fork 11
  (.fork 10
  (.fork 9
  (.fork 8
  (.leaf ⟨5, 17, R5K17.result⟩)
  (.leaf ⟨5, 372, R5K372.result⟩))
  (.leaf ⟨5, 702, R5K702.result⟩))
  (.leaf ⟨5, 1185, R5K1185.result⟩))
  (.fork 10
  (.fork 9
  (.leaf ⟨5, 2548, R5K2548.result⟩)
  (.leaf ⟨5, 2920, R5K2920.result⟩))
  (.leaf ⟨5, 3507, R5K3507.result⟩)))
  (.fork 6
  (.leaf ⟨5, 4108, R5K4108.result⟩)
  (.leaf ⟨5, 4171, R5K4171.result⟩))))
  (.fork 9
  (.fork 8
  (.fork 7
  (.fork 6
  (.fork 5
  (.fork 3
  (.leaf ⟨6, 7, R6K7.result⟩)
  (.leaf ⟨6, 12, R6K12.result⟩))
  (.leaf ⟨6, 50, R6K50.result⟩))
  (.fork 5
  (.leaf ⟨6, 94, R6K94.result⟩)
  (.fork 4
  (.leaf ⟨6, 107, R6K107.result⟩)
  (.leaf ⟨6, 125, R6K125.result⟩))))
  (.leaf ⟨6, 146, R6K146.result⟩))
  (.fork 7
  (.leaf ⟨6, 297, R6K297.result⟩)
  (.fork 6
  (.fork 5
  (.leaf ⟨6, 390, R6K390.result⟩)
  (.leaf ⟨6, 436, R6K436.result⟩))
  (.fork 2
  (.leaf ⟨6, 474, R6K474.result⟩)
  (.leaf ⟨6, 479, R6K479.result⟩)))))
  (.fork 7
  (.leaf ⟨6, 521, R6K521.result⟩)
  (.leaf ⟨6, 641, R6K641.result⟩))))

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
