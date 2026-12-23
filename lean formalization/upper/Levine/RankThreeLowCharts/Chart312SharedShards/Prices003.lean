import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20483 : RankThreeLowModel.test 20483 = true := Levine.RankThreeCachedPrices.sound 20483 (by kernel_check_true)

theorem price20484 : RankThreeLowModel.test 20484 = true := Levine.RankThreeCachedPrices.sound 20484 (by kernel_check_true)

theorem price20485 : RankThreeLowModel.test 20485 = true := Levine.RankThreeCachedPrices.sound 20485 (by kernel_check_true)

theorem price20486 : RankThreeLowModel.test 20486 = true := Levine.RankThreeCachedPrices.sound 20486 (by kernel_check_true)

theorem price20487 : RankThreeLowModel.test 20487 = true := Levine.RankThreeCachedPrices.sound 20487 (by kernel_check_true)

theorem price20488 : RankThreeLowModel.test 20488 = true := Levine.RankThreeCachedPrices.sound 20488 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart312
