import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0300

namespace Levine.RankThreeLowCharts.Chart300
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price19289 : RankThreeLowModel.test 19289 = true := by kernel_check_true

theorem price19290 : RankThreeLowModel.test 19290 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart300
