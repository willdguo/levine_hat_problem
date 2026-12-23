import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6504 : RankThreeLowModel.test 6504 = true := Levine.RankThreeCachedPrices.sound 6504 (by kernel_check_true)

theorem price6505 : RankThreeLowModel.test 6505 = true := Levine.RankThreeCachedPrices.sound 6505 (by kernel_check_true)

theorem price6506 : RankThreeLowModel.test 6506 = true := Levine.RankThreeCachedPrices.sound 6506 (by kernel_check_true)

theorem price6507 : RankThreeLowModel.test 6507 = true := Levine.RankThreeCachedPrices.sound 6507 (by kernel_check_true)

theorem price6508 : RankThreeLowModel.test 6508 = true := Levine.RankThreeCachedPrices.sound 6508 (by kernel_check_true)

theorem price6509 : RankThreeLowModel.test 6509 = true := Levine.RankThreeCachedPrices.sound 6509 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
