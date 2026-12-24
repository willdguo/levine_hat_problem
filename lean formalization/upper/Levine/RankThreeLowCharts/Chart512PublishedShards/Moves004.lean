import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80442 : moveTest 80442 = true := by kernel_check_true
theorem target80442 : target (flat 80442) = 30788 := of_decide_eq_true (by kernel_check_true)
theorem move80443 : moveTest 80443 = true := by kernel_check_true
theorem target80443 : target (flat 80443) = 30799 := of_decide_eq_true (by kernel_check_true)
theorem move80444 : moveTest 80444 = true := by kernel_check_true
theorem target80444 : target (flat 80444) = 30816 := of_decide_eq_true (by kernel_check_true)
theorem move80445 : moveTest 80445 = true := by kernel_check_true
theorem target80445 : target (flat 80445) = 30813 := of_decide_eq_true (by kernel_check_true)
theorem move80446 : moveTest 80446 = true := by kernel_check_true
theorem target80446 : target (flat 80446) = 30812 := of_decide_eq_true (by kernel_check_true)
theorem move80447 : moveTest 80447 = true := by kernel_check_true
theorem target80447 : target (flat 80447) = 30801 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
