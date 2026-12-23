import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45833 : RankThreeLowModel.test 45833 = true := by kernel_check_true

theorem price45834 : RankThreeLowModel.test 45834 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1092
