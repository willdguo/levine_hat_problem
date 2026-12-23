import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50133 : RankThreeLowModel.test 50133 = true := Levine.RankThreeCachedPrices.sound 50133 (by kernel_check_true)

theorem price50134 : RankThreeLowModel.test 50134 = true := Levine.RankThreeCachedPrices.sound 50134 (by kernel_check_true)

theorem price50135 : RankThreeLowModel.test 50135 = true := Levine.RankThreeCachedPrices.sound 50135 (by kernel_check_true)

theorem price50136 : RankThreeLowModel.test 50136 = true := Levine.RankThreeCachedPrices.sound 50136 (by kernel_check_true)

theorem price50137 : RankThreeLowModel.test 50137 = true := Levine.RankThreeCachedPrices.sound 50137 (by kernel_check_true)

theorem price50138 : RankThreeLowModel.test 50138 = true := Levine.RankThreeCachedPrices.sound 50138 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
