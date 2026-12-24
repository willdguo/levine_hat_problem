import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51292 : moveTest 51292 = true := by kernel_check_true
theorem target51292 : target (flat 51292) = 17578 := of_decide_eq_true (by kernel_check_true)
theorem move51293 : moveTest 51293 = true := by kernel_check_true
theorem target51293 : target (flat 51293) = 17564 := of_decide_eq_true (by kernel_check_true)
theorem move51294 : moveTest 51294 = true := by kernel_check_true
theorem target51294 : target (flat 51294) = 17566 := of_decide_eq_true (by kernel_check_true)
theorem move51295 : moveTest 51295 = true := by kernel_check_true
theorem target51295 : target (flat 51295) = 17570 := of_decide_eq_true (by kernel_check_true)
theorem move51296 : moveTest 51296 = true := by kernel_check_true
theorem target51296 : target (flat 51296) = 17576 := of_decide_eq_true (by kernel_check_true)
theorem move51297 : moveTest 51297 = true := by kernel_check_true
theorem target51297 : target (flat 51297) = 17575 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
