import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6652 : RankThreeLowModel.test 6652 = true := Levine.RankThreeCachedPrices.sound 6652 (by kernel_check_true)

theorem price6653 : RankThreeLowModel.test 6653 = true := Levine.RankThreeCachedPrices.sound 6653 (by kernel_check_true)

theorem price6654 : RankThreeLowModel.test 6654 = true := Levine.RankThreeCachedPrices.sound 6654 (by kernel_check_true)

theorem price6655 : RankThreeLowModel.test 6655 = true := Levine.RankThreeCachedPrices.sound 6655 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart67
