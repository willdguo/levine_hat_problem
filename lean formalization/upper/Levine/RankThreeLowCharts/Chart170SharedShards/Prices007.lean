import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price13404 : RankThreeLowModel.test 13404 = true := by kernel_check_true

theorem price13405 : RankThreeLowModel.test 13405 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart170
