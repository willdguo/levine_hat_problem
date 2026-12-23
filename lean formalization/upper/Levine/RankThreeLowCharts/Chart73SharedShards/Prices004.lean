import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6750 : RankThreeLowModel.test 6750 = true := Levine.RankThreeCachedPrices.sound 6750 (by kernel_check_true)

theorem price6751 : RankThreeLowModel.test 6751 = true := Levine.RankThreeCachedPrices.sound 6751 (by kernel_check_true)

theorem price6752 : RankThreeLowModel.test 6752 = true := Levine.RankThreeCachedPrices.sound 6752 (by kernel_check_true)

theorem price6753 : RankThreeLowModel.test 6753 = true := Levine.RankThreeCachedPrices.sound 6753 (by kernel_check_true)

theorem price6754 : RankThreeLowModel.test 6754 = true := Levine.RankThreeCachedPrices.sound 6754 (by kernel_check_true)

theorem price6755 : RankThreeLowModel.test 6755 = true := Levine.RankThreeCachedPrices.sound 6755 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart73
