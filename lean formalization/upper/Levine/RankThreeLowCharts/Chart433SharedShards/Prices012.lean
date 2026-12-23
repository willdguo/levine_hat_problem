import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24327 : RankThreeLowModel.test 24327 = true := by kernel_check_true

theorem price24328 : RankThreeLowModel.test 24328 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart433
