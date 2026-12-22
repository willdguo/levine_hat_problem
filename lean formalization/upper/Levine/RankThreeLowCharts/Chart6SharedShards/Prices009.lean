import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price1338 : RankThreeLowModel.test 1338 = true := by kernel_check_true


theorem price1339 : RankThreeLowModel.test 1339 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart6
