import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30788 : RankThreeLowModel.test 30788 = true := by kernel_check_true

theorem price30789 : RankThreeLowModel.test 30789 = true := by kernel_check_true

theorem price30790 : RankThreeLowModel.test 30790 = true := by kernel_check_true

theorem price30791 : RankThreeLowModel.test 30791 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
