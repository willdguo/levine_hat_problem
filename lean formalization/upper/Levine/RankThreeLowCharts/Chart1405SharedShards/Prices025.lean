import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price49803 : RankThreeLowModel.test 49803 = true := by kernel_check_true

theorem price49804 : RankThreeLowModel.test 49804 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1405
