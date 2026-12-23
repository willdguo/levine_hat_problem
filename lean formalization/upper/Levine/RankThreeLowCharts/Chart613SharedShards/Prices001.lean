import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price35042 : RankThreeLowModel.test 35042 = true := by kernel_check_true

theorem price35043 : RankThreeLowModel.test 35043 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart613
