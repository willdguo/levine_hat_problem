import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80424 : moveTest 80424 = true := by kernel_check_true
theorem target80424 : target (flat 80424) = 30811 := of_decide_eq_true (by kernel_check_true)
theorem move80425 : moveTest 80425 = true := by kernel_check_true
theorem target80425 : target (flat 80425) = 30810 := of_decide_eq_true (by kernel_check_true)
theorem move80426 : moveTest 80426 = true := by kernel_check_true
theorem target80426 : target (flat 80426) = 30795 := of_decide_eq_true (by kernel_check_true)
theorem move80427 : moveTest 80427 = true := by kernel_check_true
theorem target80427 : target (flat 80427) = 30797 := of_decide_eq_true (by kernel_check_true)
theorem move80428 : moveTest 80428 = true := by kernel_check_true
theorem target80428 : target (flat 80428) = 30799 := of_decide_eq_true (by kernel_check_true)
theorem move80429 : moveTest 80429 = true := by kernel_check_true
theorem target80429 : target (flat 80429) = 30806 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
