import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price19005 : RankThreeLowModel.test 19005 = true := by kernel_check_true

theorem price19006 : RankThreeLowModel.test 19006 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart285
