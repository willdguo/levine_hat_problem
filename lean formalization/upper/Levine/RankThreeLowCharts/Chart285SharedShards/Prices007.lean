import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price19001 : RankThreeLowModel.test 19001 = true := by kernel_check_true

theorem price19002 : RankThreeLowModel.test 19002 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart285
