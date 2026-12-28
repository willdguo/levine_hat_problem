import Levine.ChartWalshData.SignedPivot5_112
import Levine.MiddleRankIndex

namespace Levine.Dec26PriorFive112
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def index : Verified 5 := Verified.single (r := 5) (k := 112)
  ChartWalshPrice.SignedPivot5_112.checked

theorem bits_eq : index.bits = 2 ^ 112 := rfl

theorem checked (k : Fin (Archive.count 5)) (h : (2 ^ 112 : Nat).testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  apply index.sound k
  rw [bits_eq]
  exact h

end Levine.Dec26PriorFive112
