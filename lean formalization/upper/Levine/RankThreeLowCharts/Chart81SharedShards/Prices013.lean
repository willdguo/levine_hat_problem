import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price8460 : RankThreeLowModel.test 8460 = true := by kernel_check_true

theorem price8461 : RankThreeLowModel.test 8461 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart81
