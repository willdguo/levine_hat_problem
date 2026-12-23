import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21204 : RankThreeLowModel.test 21204 = true := Levine.RankThreeCachedPrices.sound 21204 (by kernel_check_true)

theorem price21205 : RankThreeLowModel.test 21205 = true := Levine.RankThreeCachedPrices.sound 21205 (by kernel_check_true)

theorem price21206 : RankThreeLowModel.test 21206 = true := Levine.RankThreeCachedPrices.sound 21206 (by kernel_check_true)

theorem price21207 : RankThreeLowModel.test 21207 = true := Levine.RankThreeCachedPrices.sound 21207 (by kernel_check_true)

theorem price21208 : RankThreeLowModel.test 21208 = true := Levine.RankThreeCachedPrices.sound 21208 (by kernel_check_true)

theorem price21209 : RankThreeLowModel.test 21209 = true := Levine.RankThreeCachedPrices.sound 21209 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
