import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21210 : RankThreeLowModel.test 21210 = true := Levine.RankThreeCachedPrices.sound 21210 (by kernel_check_true)

theorem price21211 : RankThreeLowModel.test 21211 = true := Levine.RankThreeCachedPrices.sound 21211 (by kernel_check_true)

theorem price21212 : RankThreeLowModel.test 21212 = true := Levine.RankThreeCachedPrices.sound 21212 (by kernel_check_true)

theorem price21213 : RankThreeLowModel.test 21213 = true := Levine.RankThreeCachedPrices.sound 21213 (by kernel_check_true)

theorem price21214 : RankThreeLowModel.test 21214 = true := Levine.RankThreeCachedPrices.sound 21214 (by kernel_check_true)

theorem price21215 : RankThreeLowModel.test 21215 = true := Levine.RankThreeCachedPrices.sound 21215 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
