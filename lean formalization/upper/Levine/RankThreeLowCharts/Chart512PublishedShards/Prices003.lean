import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30800 : RankThreeLowModel.test 30800 = true := by kernel_check_true

theorem price30801 : RankThreeLowModel.test 30801 = true := by kernel_check_true

theorem price30802 : RankThreeLowModel.test 30802 = true := by kernel_check_true

theorem price30803 : RankThreeLowModel.test 30803 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
