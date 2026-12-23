import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6480 : RankThreeLowModel.test 6480 = true := Levine.RankThreeCachedPrices.sound 6480 (by kernel_check_true)

theorem price6481 : RankThreeLowModel.test 6481 = true := Levine.RankThreeCachedPrices.sound 6481 (by kernel_check_true)

theorem price6482 : RankThreeLowModel.test 6482 = true := Levine.RankThreeCachedPrices.sound 6482 (by kernel_check_true)

theorem price6483 : RankThreeLowModel.test 6483 = true := Levine.RankThreeCachedPrices.sound 6483 (by kernel_check_true)

theorem price6484 : RankThreeLowModel.test 6484 = true := Levine.RankThreeCachedPrices.sound 6484 (by kernel_check_true)

theorem price6485 : RankThreeLowModel.test 6485 = true := Levine.RankThreeCachedPrices.sound 6485 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
