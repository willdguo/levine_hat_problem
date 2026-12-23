import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10899 : RankThreeLowModel.test 10899 = true := Levine.RankThreeCachedPrices.sound 10899 (by kernel_check_true)

theorem price10900 : RankThreeLowModel.test 10900 = true := Levine.RankThreeCachedPrices.sound 10900 (by kernel_check_true)

theorem price10901 : RankThreeLowModel.test 10901 = true := Levine.RankThreeCachedPrices.sound 10901 (by kernel_check_true)

theorem price10902 : RankThreeLowModel.test 10902 = true := Levine.RankThreeCachedPrices.sound 10902 (by kernel_check_true)

theorem price10903 : RankThreeLowModel.test 10903 = true := Levine.RankThreeCachedPrices.sound 10903 (by kernel_check_true)

theorem price10904 : RankThreeLowModel.test 10904 = true := Levine.RankThreeCachedPrices.sound 10904 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
