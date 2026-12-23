import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6492 : RankThreeLowModel.test 6492 = true := Levine.RankThreeCachedPrices.sound 6492 (by kernel_check_true)

theorem price6493 : RankThreeLowModel.test 6493 = true := Levine.RankThreeCachedPrices.sound 6493 (by kernel_check_true)

theorem price6494 : RankThreeLowModel.test 6494 = true := Levine.RankThreeCachedPrices.sound 6494 (by kernel_check_true)

theorem price6495 : RankThreeLowModel.test 6495 = true := Levine.RankThreeCachedPrices.sound 6495 (by kernel_check_true)

theorem price6496 : RankThreeLowModel.test 6496 = true := Levine.RankThreeCachedPrices.sound 6496 (by kernel_check_true)

theorem price6497 : RankThreeLowModel.test 6497 = true := Levine.RankThreeCachedPrices.sound 6497 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
