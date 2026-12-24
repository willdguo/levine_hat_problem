import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0820

namespace Levine.RankThreeLowCharts.Chart820
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move98425 : moveTest 98425 = true := by kernel_check_true
theorem target98425 : target (flat 98425) = 41877 := of_decide_eq_true (by kernel_check_true)
theorem move98426 : moveTest 98426 = true := by kernel_check_true
theorem target98426 : target (flat 98426) = 41888 := of_decide_eq_true (by kernel_check_true)


end Levine.RankThreeLowCharts.Chart820
