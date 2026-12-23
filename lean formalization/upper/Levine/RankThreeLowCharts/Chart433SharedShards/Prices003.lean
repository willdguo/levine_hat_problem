import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24309 : RankThreeLowModel.test 24309 = true := by kernel_check_true

theorem price24310 : RankThreeLowModel.test 24310 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart433
