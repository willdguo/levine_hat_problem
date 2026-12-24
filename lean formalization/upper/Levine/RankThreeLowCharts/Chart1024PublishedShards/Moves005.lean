import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104326 : moveTest 104326 = true := by kernel_check_true
theorem target104326 : target (flat 104326) = 45036 := of_decide_eq_true (by kernel_check_true)
theorem move104327 : moveTest 104327 = true := by kernel_check_true
theorem target104327 : target (flat 104327) = 45042 := of_decide_eq_true (by kernel_check_true)
theorem move104328 : moveTest 104328 = true := by kernel_check_true
theorem target104328 : target (flat 104328) = 45057 := of_decide_eq_true (by kernel_check_true)
theorem move104329 : moveTest 104329 = true := by kernel_check_true
theorem target104329 : target (flat 104329) = 45034 := of_decide_eq_true (by kernel_check_true)
theorem move104330 : moveTest 104330 = true := by kernel_check_true
theorem target104330 : target (flat 104330) = 45040 := of_decide_eq_true (by kernel_check_true)
theorem move104331 : moveTest 104331 = true := by kernel_check_true
theorem target104331 : target (flat 104331) = 45055 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
