import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80478 : moveTest 80478 = true := by kernel_check_true
theorem target80478 : target (flat 80478) = 30818 := of_decide_eq_true (by kernel_check_true)
theorem move80479 : moveTest 80479 = true := by kernel_check_true
theorem target80479 : target (flat 80479) = 30814 := of_decide_eq_true (by kernel_check_true)


end Levine.RankThreeLowCharts.Chart512
