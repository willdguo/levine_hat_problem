import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50193 : RankThreeLowModel.test 50193 = true := Levine.RankThreeCachedPrices.sound 50193 (by kernel_check_true)

theorem price50194 : RankThreeLowModel.test 50194 = true := Levine.RankThreeCachedPrices.sound 50194 (by kernel_check_true)

theorem price50195 : RankThreeLowModel.test 50195 = true := Levine.RankThreeCachedPrices.sound 50195 (by kernel_check_true)

theorem price50196 : RankThreeLowModel.test 50196 = true := Levine.RankThreeCachedPrices.sound 50196 (by kernel_check_true)

theorem price50197 : RankThreeLowModel.test 50197 = true := Levine.RankThreeCachedPrices.sound 50197 (by kernel_check_true)

theorem price50198 : RankThreeLowModel.test 50198 = true := Levine.RankThreeCachedPrices.sound 50198 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
