import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0971

namespace Levine.RankThreeLowCharts.Chart971
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move101878 : moveTest 101878 = true := by kernel_check_true
theorem target101878 : target (flat 101878) = 43948 := of_decide_eq_true (by kernel_check_true)
theorem move101879 : moveTest 101879 = true := by kernel_check_true
theorem target101879 : target (flat 101879) = 43944 := of_decide_eq_true (by kernel_check_true)


end Levine.RankThreeLowCharts.Chart971
