import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price36400 : RankThreeLowModel.test 36400 = true := by kernel_check_true

theorem price36401 : RankThreeLowModel.test 36401 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart648
