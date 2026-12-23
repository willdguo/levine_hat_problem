import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price35060 : RankThreeLowModel.test 35060 = true := by kernel_check_true

theorem price35061 : RankThreeLowModel.test 35061 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart613
