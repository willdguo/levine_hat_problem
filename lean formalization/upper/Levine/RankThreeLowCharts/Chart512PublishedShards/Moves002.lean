import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80430 : moveTest 80430 = true := by kernel_check_true
theorem target80430 : target (flat 80430) = 30790 := of_decide_eq_true (by kernel_check_true)
theorem move80431 : moveTest 80431 = true := by kernel_check_true
theorem target80431 : target (flat 80431) = 30804 := of_decide_eq_true (by kernel_check_true)
theorem move80432 : moveTest 80432 = true := by kernel_check_true
theorem target80432 : target (flat 80432) = 30818 := of_decide_eq_true (by kernel_check_true)
theorem move80433 : moveTest 80433 = true := by kernel_check_true
theorem target80433 : target (flat 80433) = 30791 := of_decide_eq_true (by kernel_check_true)
theorem move80434 : moveTest 80434 = true := by kernel_check_true
theorem target80434 : target (flat 80434) = 30806 := of_decide_eq_true (by kernel_check_true)
theorem move80435 : moveTest 80435 = true := by kernel_check_true
theorem target80435 : target (flat 80435) = 30814 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
