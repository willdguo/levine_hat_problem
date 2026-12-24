import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104332 : moveTest 104332 = true := by kernel_check_true
theorem target104332 : target (flat 104332) = 45044 := of_decide_eq_true (by kernel_check_true)
theorem move104333 : moveTest 104333 = true := by kernel_check_true
theorem target104333 : target (flat 104333) = 45045 := of_decide_eq_true (by kernel_check_true)
theorem move104334 : moveTest 104334 = true := by kernel_check_true
theorem target104334 : target (flat 104334) = 45058 := of_decide_eq_true (by kernel_check_true)
theorem move104335 : moveTest 104335 = true := by kernel_check_true
theorem target104335 : target (flat 104335) = 45059 := of_decide_eq_true (by kernel_check_true)
theorem move104336 : moveTest 104336 = true := by kernel_check_true
theorem target104336 : target (flat 104336) = 45033 := of_decide_eq_true (by kernel_check_true)
theorem move104337 : moveTest 104337 = true := by kernel_check_true
theorem target104337 : target (flat 104337) = 45032 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
