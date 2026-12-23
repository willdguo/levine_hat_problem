import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20531 : RankThreeLowModel.test 20531 = true := Levine.RankThreeCachedPrices.sound 20531 (by kernel_check_true)

theorem price20532 : RankThreeLowModel.test 20532 = true := Levine.RankThreeCachedPrices.sound 20532 (by kernel_check_true)

theorem price20533 : RankThreeLowModel.test 20533 = true := Levine.RankThreeCachedPrices.sound 20533 (by kernel_check_true)

theorem price20534 : RankThreeLowModel.test 20534 = true := Levine.RankThreeCachedPrices.sound 20534 (by kernel_check_true)

theorem price20535 : RankThreeLowModel.test 20535 = true := Levine.RankThreeCachedPrices.sound 20535 (by kernel_check_true)

theorem price20536 : RankThreeLowModel.test 20536 = true := Levine.RankThreeCachedPrices.sound 20536 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart312
