import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80454 : moveTest 80454 = true := by kernel_check_true
theorem target80454 : target (flat 80454) = 30792 := of_decide_eq_true (by kernel_check_true)
theorem move80455 : moveTest 80455 = true := by kernel_check_true
theorem target80455 : target (flat 80455) = 30812 := of_decide_eq_true (by kernel_check_true)
theorem move80456 : moveTest 80456 = true := by kernel_check_true
theorem target80456 : target (flat 80456) = 30811 := of_decide_eq_true (by kernel_check_true)
theorem move80457 : moveTest 80457 = true := by kernel_check_true
theorem target80457 : target (flat 80457) = 30794 := of_decide_eq_true (by kernel_check_true)
theorem move80458 : moveTest 80458 = true := by kernel_check_true
theorem target80458 : target (flat 80458) = 30807 := of_decide_eq_true (by kernel_check_true)
theorem move80459 : moveTest 80459 = true := by kernel_check_true
theorem target80459 : target (flat 80459) = 30809 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
