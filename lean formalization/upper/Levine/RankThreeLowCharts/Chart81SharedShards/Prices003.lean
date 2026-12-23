import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price8440 : RankThreeLowModel.test 8440 = true := by kernel_check_true

theorem price8441 : RankThreeLowModel.test 8441 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart81
