import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80466 : moveTest 80466 = true := by kernel_check_true
theorem target80466 : target (flat 80466) = 30800 := of_decide_eq_true (by kernel_check_true)
theorem move80467 : moveTest 80467 = true := by kernel_check_true
theorem target80467 : target (flat 80467) = 30797 := of_decide_eq_true (by kernel_check_true)
theorem move80468 : moveTest 80468 = true := by kernel_check_true
theorem target80468 : target (flat 80468) = 30803 := of_decide_eq_true (by kernel_check_true)
theorem move80469 : moveTest 80469 = true := by kernel_check_true
theorem target80469 : target (flat 80469) = 30789 := of_decide_eq_true (by kernel_check_true)
theorem move80470 : moveTest 80470 = true := by kernel_check_true
theorem target80470 : target (flat 80470) = 30817 := of_decide_eq_true (by kernel_check_true)
theorem move80471 : moveTest 80471 = true := by kernel_check_true
theorem target80471 : target (flat 80471) = 30793 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
