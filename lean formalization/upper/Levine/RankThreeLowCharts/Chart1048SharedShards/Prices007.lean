import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45402 : RankThreeLowModel.test 45402 = true := by kernel_check_true

theorem price45403 : RankThreeLowModel.test 45403 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1048
