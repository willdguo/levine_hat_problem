import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80472 : moveTest 80472 = true := by kernel_check_true
theorem target80472 : target (flat 80472) = 30813 := of_decide_eq_true (by kernel_check_true)
theorem move80473 : moveTest 80473 = true := by kernel_check_true
theorem target80473 : target (flat 80473) = 30810 := of_decide_eq_true (by kernel_check_true)
theorem move80474 : moveTest 80474 = true := by kernel_check_true
theorem target80474 : target (flat 80474) = 30796 := of_decide_eq_true (by kernel_check_true)
theorem move80475 : moveTest 80475 = true := by kernel_check_true
theorem target80475 : target (flat 80475) = 30805 := of_decide_eq_true (by kernel_check_true)
theorem move80476 : moveTest 80476 = true := by kernel_check_true
theorem target80476 : target (flat 80476) = 30808 := of_decide_eq_true (by kernel_check_true)
theorem move80477 : moveTest 80477 = true := by kernel_check_true
theorem target80477 : target (flat 80477) = 30790 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
