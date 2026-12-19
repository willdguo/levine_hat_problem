import Levine.LocalDoubleData.R5Batch1
import Levine.LocalDoubleData.R6Batch1
import Levine.LocalDoubleData.R5Batch2
import Levine.LocalDoubleData.R5Batch3
import Levine.LocalDoubleData.R5Batch4
import Levine.LocalDoubleData.R5Batch5
import Levine.LocalDoubleData.R4K52
import Levine.LocalDoubleData.R4K1949
import Levine.LocalDoubleData.R5K17
import Levine.LocalDoubleData.R6K7
import Levine.LocalDoubleData.R6K12
import Levine.LocalDoubleData.R6K94
import Levine.LocalDoubleData.R6K103
import Levine.LocalDoubleData.R6K107
import Levine.LocalDoubleData.R6K125
import Levine.LocalDoubleData.R6K290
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
  (.fork 7
  (.fork 6
  (.leaf ⟨5, 17, R5K17.result⟩)
  (.fork 4
  (.leaf ⟨5, 77, R5K77.result⟩)
  (.fork 3
  (.leaf ⟨5, 86, R5K86.result⟩)
  (.leaf ⟨5, 91, R5K91.result⟩))))
  (.leaf ⟨5, 151, R5K151.result⟩))
  (.fork 6
  (.leaf ⟨5, 262, R5K262.result⟩)
  (.fork 4
  (.leaf ⟨5, 354, R5K354.result⟩)
  (.leaf ⟨5, 372, R5K372.result⟩))))
  (.fork 7
  (.fork 6
  (.fork 5
  (.leaf ⟨5, 517, R5K517.result⟩)
  (.leaf ⟨5, 568, R5K568.result⟩))
  (.leaf ⟨5, 576, R5K576.result⟩))
  (.leaf ⟨5, 702, R5K702.result⟩)))
  (.fork 9
  (.fork 8
  (.fork 7
  (.fork 6
  (.fork 2
  (.leaf ⟨5, 1082, R5K1082.result⟩)
  (.leaf ⟨5, 1087, R5K1087.result⟩))
  (.leaf ⟨5, 1148, R5K1148.result⟩))
  (.fork 5
  (.leaf ⟨5, 1180, R5K1180.result⟩)
  (.leaf ⟨5, 1185, R5K1185.result⟩)))
  (.fork 7
  (.leaf ⟨5, 1327, R5K1327.result⟩)
  (.leaf ⟨5, 1468, R5K1468.result⟩)))
  (.fork 8
  (.leaf ⟨5, 1741, R5K1741.result⟩)
  (.fork 5
  (.leaf ⟨5, 1797, R5K1797.result⟩)
  (.leaf ⟨5, 1829, R5K1829.result⟩)))))
  (.fork 10
  (.fork 9
  (.fork 8
  (.fork 7
  (.leaf ⟨5, 2171, R5K2171.result⟩)
  (.leaf ⟨5, 2222, R5K2222.result⟩))
  (.fork 6
  (.leaf ⟨5, 2466, R5K2466.result⟩)
  (.leaf ⟨5, 2548, R5K2548.result⟩)))
  (.fork 8
  (.fork 7
  (.fork 4
  (.leaf ⟨5, 2638, R5K2638.result⟩)
  (.leaf ⟨5, 2653, R5K2653.result⟩))
  (.leaf ⟨5, 2710, R5K2710.result⟩))
  (.fork 7
  (.fork 6
  (.leaf ⟨5, 2822, R5K2822.result⟩)
  (.fork 5
  (.leaf ⟨5, 2896, R5K2896.result⟩)
  (.leaf ⟨5, 2920, R5K2920.result⟩)))
  (.leaf ⟨5, 3046, R5K3046.result⟩))))
  (.fork 9
  (.fork 8
  (.fork 5
  (.leaf ⟨5, 3226, R5K3226.result⟩)
  (.leaf ⟨5, 3244, R5K3244.result⟩))
  (.fork 7
  (.leaf ⟨5, 3423, R5K3423.result⟩)
  (.leaf ⟨5, 3507, R5K3507.result⟩)))
  (.fork 8
  (.fork 7
  (.leaf ⟨5, 3624, R5K3624.result⟩)
  (.leaf ⟨5, 3734, R5K3734.result⟩))
  (.leaf ⟨5, 3893, R5K3893.result⟩)))))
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
  (.fork 3
  (.leaf ⟨6, 103, R6K103.result⟩)
  (.leaf ⟨6, 107, R6K107.result⟩))
  (.leaf ⟨6, 125, R6K125.result⟩))))
  (.leaf ⟨6, 146, R6K146.result⟩))
  (.fork 7
  (.fork 3
  (.leaf ⟨6, 290, R6K290.result⟩)
  (.leaf ⟨6, 297, R6K297.result⟩))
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
