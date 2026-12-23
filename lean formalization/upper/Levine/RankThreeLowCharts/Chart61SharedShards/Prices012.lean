import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6546 : RankThreeLowModel.test 6546 = true := Levine.RankThreeCachedPrices.sound 6546 (by kernel_check_true)

theorem price6547 : RankThreeLowModel.test 6547 = true := Levine.RankThreeCachedPrices.sound 6547 (by kernel_check_true)

theorem price6548 : RankThreeLowModel.test 6548 = true := Levine.RankThreeCachedPrices.sound 6548 (by kernel_check_true)

theorem price6549 : RankThreeLowModel.test 6549 = true := Levine.RankThreeCachedPrices.sound 6549 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
