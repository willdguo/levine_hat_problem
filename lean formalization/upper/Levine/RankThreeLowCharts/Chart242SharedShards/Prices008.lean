import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17096 : RankThreeLowModel.test 17096 = true := by kernel_check_true

theorem price17097 : RankThreeLowModel.test 17097 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart242
