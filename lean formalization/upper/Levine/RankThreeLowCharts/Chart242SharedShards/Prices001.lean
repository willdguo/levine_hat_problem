import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17082 : RankThreeLowModel.test 17082 = true := by kernel_check_true

theorem price17083 : RankThreeLowModel.test 17083 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart242
