import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104302 : moveTest 104302 = true := by kernel_check_true
theorem target104302 : target (flat 104302) = 45053 := of_decide_eq_true (by kernel_check_true)
theorem move104303 : moveTest 104303 = true := by kernel_check_true
theorem target104303 : target (flat 104303) = 45051 := of_decide_eq_true (by kernel_check_true)
theorem move104304 : moveTest 104304 = true := by kernel_check_true
theorem target104304 : target (flat 104304) = 45058 := of_decide_eq_true (by kernel_check_true)
theorem move104305 : moveTest 104305 = true := by kernel_check_true
theorem target104305 : target (flat 104305) = 45059 := of_decide_eq_true (by kernel_check_true)
theorem move104306 : moveTest 104306 = true := by kernel_check_true
theorem target104306 : target (flat 104306) = 45037 := of_decide_eq_true (by kernel_check_true)
theorem move104307 : moveTest 104307 = true := by kernel_check_true
theorem target104307 : target (flat 104307) = 45033 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
