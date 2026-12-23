import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price8399 : RankThreeLowModel.test 8399 = true := by kernel_check_true

theorem price8400 : RankThreeLowModel.test 8400 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart80
