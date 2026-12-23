import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30901 : RankThreeLowModel.test 30901 = true := by kernel_check_true

theorem price30902 : RankThreeLowModel.test 30902 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart515
