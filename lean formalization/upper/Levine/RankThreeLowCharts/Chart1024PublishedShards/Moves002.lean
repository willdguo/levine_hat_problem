import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104308 : moveTest 104308 = true := by kernel_check_true
theorem target104308 : target (flat 104308) = 45036 := of_decide_eq_true (by kernel_check_true)
theorem move104309 : moveTest 104309 = true := by kernel_check_true
theorem target104309 : target (flat 104309) = 45050 := of_decide_eq_true (by kernel_check_true)
theorem move104310 : moveTest 104310 = true := by kernel_check_true
theorem target104310 : target (flat 104310) = 45034 := of_decide_eq_true (by kernel_check_true)
theorem move104311 : moveTest 104311 = true := by kernel_check_true
theorem target104311 : target (flat 104311) = 45035 := of_decide_eq_true (by kernel_check_true)
theorem move104312 : moveTest 104312 = true := by kernel_check_true
theorem target104312 : target (flat 104312) = 45049 := of_decide_eq_true (by kernel_check_true)
theorem move104313 : moveTest 104313 = true := by kernel_check_true
theorem target104313 : target (flat 104313) = 45030 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
