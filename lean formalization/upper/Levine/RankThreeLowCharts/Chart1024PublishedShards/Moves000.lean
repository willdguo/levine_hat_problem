import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104296 : moveTest 104296 = true := by kernel_check_true
theorem target104296 : target (flat 104296) = 45054 := of_decide_eq_true (by kernel_check_true)
theorem move104297 : moveTest 104297 = true := by kernel_check_true
theorem target104297 : target (flat 104297) = 45057 := of_decide_eq_true (by kernel_check_true)
theorem move104298 : moveTest 104298 = true := by kernel_check_true
theorem target104298 : target (flat 104298) = 45055 := of_decide_eq_true (by kernel_check_true)
theorem move104299 : moveTest 104299 = true := by kernel_check_true
theorem target104299 : target (flat 104299) = 45056 := of_decide_eq_true (by kernel_check_true)
theorem move104300 : moveTest 104300 = true := by kernel_check_true
theorem target104300 : target (flat 104300) = 45046 := of_decide_eq_true (by kernel_check_true)
theorem move104301 : moveTest 104301 = true := by kernel_check_true
theorem target104301 : target (flat 104301) = 45050 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
