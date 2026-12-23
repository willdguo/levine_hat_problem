import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price13422 : RankThreeLowModel.test 13422 = true := by kernel_check_true

theorem price13423 : RankThreeLowModel.test 13423 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart170
