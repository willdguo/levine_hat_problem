import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45160 : RankThreeLowModel.test 45160 = true := by kernel_check_true

theorem price45161 : RankThreeLowModel.test 45161 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1027
