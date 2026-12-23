import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20525 : RankThreeLowModel.test 20525 = true := Levine.RankThreeCachedPrices.sound 20525 (by kernel_check_true)

theorem price20526 : RankThreeLowModel.test 20526 = true := Levine.RankThreeCachedPrices.sound 20526 (by kernel_check_true)

theorem price20527 : RankThreeLowModel.test 20527 = true := Levine.RankThreeCachedPrices.sound 20527 (by kernel_check_true)

theorem price20528 : RankThreeLowModel.test 20528 = true := Levine.RankThreeCachedPrices.sound 20528 (by kernel_check_true)

theorem price20529 : RankThreeLowModel.test 20529 = true := Levine.RankThreeCachedPrices.sound 20529 (by kernel_check_true)

theorem price20530 : RankThreeLowModel.test 20530 = true := Levine.RankThreeCachedPrices.sound 20530 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart312
