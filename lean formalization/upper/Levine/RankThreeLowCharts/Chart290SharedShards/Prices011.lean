import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price19165 : RankThreeLowModel.test 19165 = true := by kernel_check_true
end Levine.RankThreeLowCharts.Chart290
