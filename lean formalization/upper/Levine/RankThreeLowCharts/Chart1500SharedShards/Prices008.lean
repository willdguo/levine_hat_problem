import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50403 : RankThreeLowModel.test 50403 = true := by kernel_check_true

theorem price50404 : RankThreeLowModel.test 50404 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1500
