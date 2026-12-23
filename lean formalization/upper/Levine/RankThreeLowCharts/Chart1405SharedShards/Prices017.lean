import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price49787 : RankThreeLowModel.test 49787 = true := by kernel_check_true

theorem price49788 : RankThreeLowModel.test 49788 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1405
