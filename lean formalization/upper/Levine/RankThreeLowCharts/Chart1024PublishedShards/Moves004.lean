import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104320 : moveTest 104320 = true := by kernel_check_true
theorem target104320 : target (flat 104320) = 45040 := of_decide_eq_true (by kernel_check_true)
theorem move104321 : moveTest 104321 = true := by kernel_check_true
theorem target104321 : target (flat 104321) = 45041 := of_decide_eq_true (by kernel_check_true)
theorem move104322 : moveTest 104322 = true := by kernel_check_true
theorem target104322 : target (flat 104322) = 45051 := of_decide_eq_true (by kernel_check_true)
theorem move104323 : moveTest 104323 = true := by kernel_check_true
theorem target104323 : target (flat 104323) = 45052 := of_decide_eq_true (by kernel_check_true)
theorem move104324 : moveTest 104324 = true := by kernel_check_true
theorem target104324 : target (flat 104324) = 45031 := of_decide_eq_true (by kernel_check_true)
theorem move104325 : moveTest 104325 = true := by kernel_check_true
theorem target104325 : target (flat 104325) = 45048 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
