import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30929 : RankThreeLowModel.test 30929 = true := by kernel_check_true

theorem price30930 : RankThreeLowModel.test 30930 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart515
