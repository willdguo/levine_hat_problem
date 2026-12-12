import Levine.GraphSpanDeferred
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal17 (_ : Nat) (_ : List Nat) := false

theorem tags17 : row17.agrees = true := by kernel_check_true

theorem part17_0 : Segment (row17.quickSlot terminal17) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)

end Levine.RankThreeLowCharts
