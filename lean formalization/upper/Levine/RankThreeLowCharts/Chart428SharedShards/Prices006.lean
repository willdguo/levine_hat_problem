import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24090 : RankThreeLowModel.test 24090 = true := by kernel_check_true

theorem price24091 : RankThreeLowModel.test 24091 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart428
