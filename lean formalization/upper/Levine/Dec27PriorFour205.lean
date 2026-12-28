import Levine.MiddleRankIndex
import Levine.ChartWalshData.ForcedK4_205

namespace Levine.Dec27PriorFour205
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def index : Verified 4 :=
  Verified.single (r := 4) (k := 205) ChartWalshPrice.ForcedK4_205.checked

theorem bits_eq : index.bits = 2 ^ 205 := rfl

theorem checked (k : Fin (Archive.count 4)) (h : (2 ^ 205 : Nat).testBit k.val = true) :
    Checked (Archive.basis 4 k.val) := by
  intro n
  exact index.sound k (by rw [bits_eq]; exact h)

end Levine.Dec27PriorFour205
