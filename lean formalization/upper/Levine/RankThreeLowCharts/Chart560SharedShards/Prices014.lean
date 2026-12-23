import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price33231 : RankThreeLowModel.test 33231 = true := Levine.RankThreeCachedPrices.sound 33231 (by kernel_check_true)

theorem price33232 : RankThreeLowModel.test 33232 = true := Levine.RankThreeCachedPrices.sound 33232 (by kernel_check_true)

theorem price33233 : RankThreeLowModel.test 33233 = true := Levine.RankThreeCachedPrices.sound 33233 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart560
