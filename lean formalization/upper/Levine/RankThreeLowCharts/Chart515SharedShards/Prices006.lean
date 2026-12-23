import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30905 : RankThreeLowModel.test 30905 = true := by kernel_check_true

theorem price30906 : RankThreeLowModel.test 30906 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart515
