import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30812 : RankThreeLowModel.test 30812 = true := by kernel_check_true

theorem price30813 : RankThreeLowModel.test 30813 = true := by kernel_check_true

theorem price30814 : RankThreeLowModel.test 30814 = true := by kernel_check_true

theorem price30815 : RankThreeLowModel.test 30815 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
