import Levine.ChartWalshData.SignedPivot5_455
import Levine.MiddleRankIndex

namespace Levine.Dec26PriorFive455
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def index : Verified 5 := Verified.single (r := 5) (k := 455)
  ChartWalshPrice.SignedPivot5_455.checked

theorem bits_eq : index.bits = 2 ^ 455 := rfl

theorem checked (k : Fin (Archive.count 5)) (h : (2 ^ 455 : Nat).testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  apply index.sound k
  rw [bits_eq]
  exact h

end Levine.Dec26PriorFive455
