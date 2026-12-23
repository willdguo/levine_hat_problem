import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price33250 : RankThreeLowModel.test 33250 = true := by kernel_check_true

theorem price33251 : RankThreeLowModel.test 33251 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart561
