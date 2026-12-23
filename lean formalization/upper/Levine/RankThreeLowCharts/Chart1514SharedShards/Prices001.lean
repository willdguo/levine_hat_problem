import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50445 : RankThreeLowModel.test 50445 = true := by kernel_check_true

theorem price50446 : RankThreeLowModel.test 50446 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart1514
