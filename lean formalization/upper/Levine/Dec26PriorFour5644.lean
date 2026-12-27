import Levine.RankFourUnsigned.Chart5644.Checked
import Levine.MiddleRankIndex

namespace Levine.Dec26PriorFour5644
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def index : Verified 4 := Verified.single (r := 4) (k := 5644)
  RankFourUnsigned.Chart5644.checked

theorem bits_eq : index.bits = 2 ^ 5644 := rfl

theorem checked (k : Fin (Archive.count 4)) (h : (2 ^ 5644 : Nat).testBit k.val = true) :
    Checked (Archive.basis 4 k.val) := by
  apply index.sound k
  rw [bits_eq]
  exact h

end Levine.Dec26PriorFour5644
