import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24123 : RankThreeLowModel.test 24123 = true := Levine.RankThreeCachedPrices.sound 24123 (by kernel_check_true)

theorem price24124 : RankThreeLowModel.test 24124 = true := Levine.RankThreeCachedPrices.sound 24124 (by kernel_check_true)

theorem price24125 : RankThreeLowModel.test 24125 = true := Levine.RankThreeCachedPrices.sound 24125 (by kernel_check_true)

theorem price24126 : RankThreeLowModel.test 24126 = true := Levine.RankThreeCachedPrices.sound 24126 (by kernel_check_true)

theorem price24127 : RankThreeLowModel.test 24127 = true := Levine.RankThreeCachedPrices.sound 24127 (by kernel_check_true)

theorem price24128 : RankThreeLowModel.test 24128 = true := Levine.RankThreeCachedPrices.sound 24128 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart429
