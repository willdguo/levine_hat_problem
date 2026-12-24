import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104338 : moveTest 104338 = true := by kernel_check_true
theorem target104338 : target (flat 104338) = 45039 := of_decide_eq_true (by kernel_check_true)
theorem move104339 : moveTest 104339 = true := by kernel_check_true
theorem target104339 : target (flat 104339) = 45038 := of_decide_eq_true (by kernel_check_true)
theorem move104340 : moveTest 104340 = true := by kernel_check_true
theorem target104340 : target (flat 104340) = 45035 := of_decide_eq_true (by kernel_check_true)
theorem move104341 : moveTest 104341 = true := by kernel_check_true
theorem target104341 : target (flat 104341) = 45041 := of_decide_eq_true (by kernel_check_true)
theorem move104342 : moveTest 104342 = true := by kernel_check_true
theorem target104342 : target (flat 104342) = 45056 := of_decide_eq_true (by kernel_check_true)
theorem move104343 : moveTest 104343 = true := by kernel_check_true
theorem target104343 : target (flat 104343) = 45030 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
