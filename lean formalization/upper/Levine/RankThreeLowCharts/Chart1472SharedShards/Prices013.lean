import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50205 : RankThreeLowModel.test 50205 = true := Levine.RankThreeCachedPrices.sound 50205 (by kernel_check_true)

theorem price50206 : RankThreeLowModel.test 50206 = true := Levine.RankThreeCachedPrices.sound 50206 (by kernel_check_true)

theorem price50207 : RankThreeLowModel.test 50207 = true := Levine.RankThreeCachedPrices.sound 50207 (by kernel_check_true)

theorem price50208 : RankThreeLowModel.test 50208 = true := Levine.RankThreeCachedPrices.sound 50208 (by kernel_check_true)

theorem price50209 : RankThreeLowModel.test 50209 = true := Levine.RankThreeCachedPrices.sound 50209 (by kernel_check_true)

theorem price50210 : RankThreeLowModel.test 50210 = true := Levine.RankThreeCachedPrices.sound 50210 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
