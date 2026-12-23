import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50187 : RankThreeLowModel.test 50187 = true := Levine.RankThreeCachedPrices.sound 50187 (by kernel_check_true)

theorem price50188 : RankThreeLowModel.test 50188 = true := Levine.RankThreeCachedPrices.sound 50188 (by kernel_check_true)

theorem price50189 : RankThreeLowModel.test 50189 = true := Levine.RankThreeCachedPrices.sound 50189 (by kernel_check_true)

theorem price50190 : RankThreeLowModel.test 50190 = true := Levine.RankThreeCachedPrices.sound 50190 (by kernel_check_true)

theorem price50191 : RankThreeLowModel.test 50191 = true := Levine.RankThreeCachedPrices.sound 50191 (by kernel_check_true)

theorem price50192 : RankThreeLowModel.test 50192 = true := Levine.RankThreeCachedPrices.sound 50192 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
