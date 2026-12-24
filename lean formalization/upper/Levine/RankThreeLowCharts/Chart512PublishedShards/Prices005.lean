import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30808 : RankThreeLowModel.test 30808 = true := by kernel_check_true

theorem price30809 : RankThreeLowModel.test 30809 = true := by kernel_check_true

theorem price30810 : RankThreeLowModel.test 30810 = true := by kernel_check_true

theorem price30811 : RankThreeLowModel.test 30811 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
