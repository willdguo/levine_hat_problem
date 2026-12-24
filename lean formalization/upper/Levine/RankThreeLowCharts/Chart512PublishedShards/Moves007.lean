import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80460 : moveTest 80460 = true := by kernel_check_true
theorem target80460 : target (flat 80460) = 30791 := of_decide_eq_true (by kernel_check_true)
theorem move80461 : moveTest 80461 = true := by kernel_check_true
theorem target80461 : target (flat 80461) = 30815 := of_decide_eq_true (by kernel_check_true)
theorem move80462 : moveTest 80462 = true := by kernel_check_true
theorem target80462 : target (flat 80462) = 30805 := of_decide_eq_true (by kernel_check_true)
theorem move80463 : moveTest 80463 = true := by kernel_check_true
theorem target80463 : target (flat 80463) = 30807 := of_decide_eq_true (by kernel_check_true)
theorem move80464 : moveTest 80464 = true := by kernel_check_true
theorem target80464 : target (flat 80464) = 30800 := of_decide_eq_true (by kernel_check_true)
theorem move80465 : moveTest 80465 = true := by kernel_check_true
theorem target80465 : target (flat 80465) = 30798 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
