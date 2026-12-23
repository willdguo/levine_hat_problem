import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21192 : RankThreeLowModel.test 21192 = true := Levine.RankThreeCachedPrices.sound 21192 (by kernel_check_true)

theorem price21193 : RankThreeLowModel.test 21193 = true := Levine.RankThreeCachedPrices.sound 21193 (by kernel_check_true)

theorem price21194 : RankThreeLowModel.test 21194 = true := Levine.RankThreeCachedPrices.sound 21194 (by kernel_check_true)

theorem price21195 : RankThreeLowModel.test 21195 = true := Levine.RankThreeCachedPrices.sound 21195 (by kernel_check_true)

theorem price21196 : RankThreeLowModel.test 21196 = true := Levine.RankThreeCachedPrices.sound 21196 (by kernel_check_true)

theorem price21197 : RankThreeLowModel.test 21197 = true := Levine.RankThreeCachedPrices.sound 21197 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
