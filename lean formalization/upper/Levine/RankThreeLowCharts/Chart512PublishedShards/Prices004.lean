import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30804 : RankThreeLowModel.test 30804 = true := by kernel_check_true

theorem price30805 : RankThreeLowModel.test 30805 = true := by kernel_check_true

theorem price30806 : RankThreeLowModel.test 30806 = true := by kernel_check_true

theorem price30807 : RankThreeLowModel.test 30807 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart512
