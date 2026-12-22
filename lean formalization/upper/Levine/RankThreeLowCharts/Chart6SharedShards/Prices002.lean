import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price1324 : RankThreeLowModel.test 1324 = true := by kernel_check_true


theorem price1325 : RankThreeLowModel.test 1325 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart6
