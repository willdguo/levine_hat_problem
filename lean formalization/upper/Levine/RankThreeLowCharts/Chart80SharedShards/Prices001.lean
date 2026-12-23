import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price8385 : RankThreeLowModel.test 8385 = true := by kernel_check_true

theorem price8386 : RankThreeLowModel.test 8386 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart80
