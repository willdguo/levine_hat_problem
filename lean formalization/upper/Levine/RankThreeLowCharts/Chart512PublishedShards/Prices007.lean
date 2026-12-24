import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30816 : RankThreeLowModel.test 30816 = true := by kernel_check_true

theorem price30817 : RankThreeLowModel.test 30817 = true := by kernel_check_true

theorem price30818 : RankThreeLowModel.test 30818 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
