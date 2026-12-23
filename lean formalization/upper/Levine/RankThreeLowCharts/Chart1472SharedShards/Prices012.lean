import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50199 : RankThreeLowModel.test 50199 = true := Levine.RankThreeCachedPrices.sound 50199 (by kernel_check_true)

theorem price50200 : RankThreeLowModel.test 50200 = true := Levine.RankThreeCachedPrices.sound 50200 (by kernel_check_true)

theorem price50201 : RankThreeLowModel.test 50201 = true := Levine.RankThreeCachedPrices.sound 50201 (by kernel_check_true)

theorem price50202 : RankThreeLowModel.test 50202 = true := Levine.RankThreeCachedPrices.sound 50202 (by kernel_check_true)

theorem price50203 : RankThreeLowModel.test 50203 = true := Levine.RankThreeCachedPrices.sound 50203 (by kernel_check_true)

theorem price50204 : RankThreeLowModel.test 50204 = true := Levine.RankThreeCachedPrices.sound 50204 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
