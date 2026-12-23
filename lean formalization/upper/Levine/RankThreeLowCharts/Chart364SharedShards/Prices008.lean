import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21234 : RankThreeLowModel.test 21234 = true := Levine.RankThreeCachedPrices.sound 21234 (by kernel_check_true)

theorem price21235 : RankThreeLowModel.test 21235 = true := Levine.RankThreeCachedPrices.sound 21235 (by kernel_check_true)

theorem price21236 : RankThreeLowModel.test 21236 = true := Levine.RankThreeCachedPrices.sound 21236 (by kernel_check_true)

theorem price21237 : RankThreeLowModel.test 21237 = true := Levine.RankThreeCachedPrices.sound 21237 (by kernel_check_true)

theorem price21238 : RankThreeLowModel.test 21238 = true := Levine.RankThreeCachedPrices.sound 21238 (by kernel_check_true)

theorem price21239 : RankThreeLowModel.test 21239 = true := Levine.RankThreeCachedPrices.sound 21239 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
