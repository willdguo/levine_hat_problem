import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price23232 : RankThreeLowModel.test 23232 = true := Levine.RankThreeCachedPrices.sound 23232 (by kernel_check_true)

theorem price23233 : RankThreeLowModel.test 23233 = true := Levine.RankThreeCachedPrices.sound 23233 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart377
