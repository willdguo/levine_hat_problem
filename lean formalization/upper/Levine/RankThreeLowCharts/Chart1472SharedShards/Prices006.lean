import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50163 : RankThreeLowModel.test 50163 = true := Levine.RankThreeCachedPrices.sound 50163 (by kernel_check_true)

theorem price50164 : RankThreeLowModel.test 50164 = true := Levine.RankThreeCachedPrices.sound 50164 (by kernel_check_true)

theorem price50165 : RankThreeLowModel.test 50165 = true := Levine.RankThreeCachedPrices.sound 50165 (by kernel_check_true)

theorem price50166 : RankThreeLowModel.test 50166 = true := Levine.RankThreeCachedPrices.sound 50166 (by kernel_check_true)

theorem price50167 : RankThreeLowModel.test 50167 = true := Levine.RankThreeCachedPrices.sound 50167 (by kernel_check_true)

theorem price50168 : RankThreeLowModel.test 50168 = true := Levine.RankThreeCachedPrices.sound 50168 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
