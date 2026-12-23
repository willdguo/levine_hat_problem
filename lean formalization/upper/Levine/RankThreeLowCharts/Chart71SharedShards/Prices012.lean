import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6680 : RankThreeLowModel.test 6680 = true := by kernel_check_true

theorem price6681 : RankThreeLowModel.test 6681 = true := by kernel_check_true

end Levine.RankThreeLowCharts.Chart71
