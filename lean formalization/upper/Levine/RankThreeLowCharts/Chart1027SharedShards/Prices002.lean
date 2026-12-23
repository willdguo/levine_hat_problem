import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45120 : RankThreeLowModel.test 45120 = true := by kernel_check_true

theorem price45121 : RankThreeLowModel.test 45121 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1027
