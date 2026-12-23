import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price23315 : RankThreeLowModel.test 23315 = true := Levine.RankThreeCachedPrices.sound 23315 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart391
