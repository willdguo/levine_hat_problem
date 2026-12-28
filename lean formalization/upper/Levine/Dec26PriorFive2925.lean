import Levine.ChartWalshData.Mixed5_2925
import Levine.MiddleRankIndex

namespace Levine.Dec26PriorFive2925
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def index : Verified 5 := Verified.single (r := 5) (k := 2925)
  ChartWalshPrice.Mixed5_2925.checked

theorem bits_eq : index.bits = 2 ^ 2925 := rfl

theorem checked (k : Fin (Archive.count 5)) (h : (2 ^ 2925 : Nat).testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  apply index.sound k
  rw [bits_eq]
  exact h

end Levine.Dec26PriorFive2925
