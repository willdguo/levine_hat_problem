import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price36250 : RankThreeLowModel.test 36250 = true := by kernel_check_true

theorem price36251 : RankThreeLowModel.test 36251 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart642
