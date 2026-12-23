import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24313 : RankThreeLowModel.test 24313 = true := by kernel_check_true

theorem price24314 : RankThreeLowModel.test 24314 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart433
