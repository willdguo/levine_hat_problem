import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30903 : RankThreeLowModel.test 30903 = true := by kernel_check_true

theorem price30904 : RankThreeLowModel.test 30904 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart515
