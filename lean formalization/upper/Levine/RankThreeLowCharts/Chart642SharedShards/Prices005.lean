import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price36240 : RankThreeLowModel.test 36240 = true := by kernel_check_true

theorem price36241 : RankThreeLowModel.test 36241 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart642
