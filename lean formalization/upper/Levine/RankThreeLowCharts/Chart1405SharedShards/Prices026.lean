import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price49805 : RankThreeLowModel.test 49805 = true := by kernel_check_true

theorem price49806 : RankThreeLowModel.test 49806 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1405
