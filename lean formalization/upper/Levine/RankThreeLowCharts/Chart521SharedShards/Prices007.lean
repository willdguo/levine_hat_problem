import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price31603 : RankThreeLowModel.test 31603 = true := by kernel_check_true

theorem price31604 : RankThreeLowModel.test 31604 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart521
