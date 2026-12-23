import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50127 : RankThreeLowModel.test 50127 = true := Levine.RankThreeCachedPrices.sound 50127 (by kernel_check_true)

theorem price50128 : RankThreeLowModel.test 50128 = true := Levine.RankThreeCachedPrices.sound 50128 (by kernel_check_true)

theorem price50129 : RankThreeLowModel.test 50129 = true := Levine.RankThreeCachedPrices.sound 50129 (by kernel_check_true)

theorem price50130 : RankThreeLowModel.test 50130 = true := Levine.RankThreeCachedPrices.sound 50130 (by kernel_check_true)

theorem price50131 : RankThreeLowModel.test 50131 = true := Levine.RankThreeCachedPrices.sound 50131 (by kernel_check_true)

theorem price50132 : RankThreeLowModel.test 50132 = true := Levine.RankThreeCachedPrices.sound 50132 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
