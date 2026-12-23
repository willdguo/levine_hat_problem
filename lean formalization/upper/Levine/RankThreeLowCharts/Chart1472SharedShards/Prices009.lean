import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50181 : RankThreeLowModel.test 50181 = true := Levine.RankThreeCachedPrices.sound 50181 (by kernel_check_true)

theorem price50182 : RankThreeLowModel.test 50182 = true := Levine.RankThreeCachedPrices.sound 50182 (by kernel_check_true)

theorem price50183 : RankThreeLowModel.test 50183 = true := Levine.RankThreeCachedPrices.sound 50183 (by kernel_check_true)

theorem price50184 : RankThreeLowModel.test 50184 = true := Levine.RankThreeCachedPrices.sound 50184 (by kernel_check_true)

theorem price50185 : RankThreeLowModel.test 50185 = true := Levine.RankThreeCachedPrices.sound 50185 (by kernel_check_true)

theorem price50186 : RankThreeLowModel.test 50186 = true := Levine.RankThreeCachedPrices.sound 50186 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
