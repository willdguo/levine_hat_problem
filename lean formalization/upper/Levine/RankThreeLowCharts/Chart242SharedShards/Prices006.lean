import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17092 : RankThreeLowModel.test 17092 = true := by kernel_check_true

theorem price17093 : RankThreeLowModel.test 17093 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart242
