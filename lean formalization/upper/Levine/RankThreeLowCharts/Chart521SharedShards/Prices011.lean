import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price31611 : RankThreeLowModel.test 31611 = true := by kernel_check_true

theorem price31612 : RankThreeLowModel.test 31612 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart521
