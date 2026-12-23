import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10905 : RankThreeLowModel.test 10905 = true := Levine.RankThreeCachedPrices.sound 10905 (by kernel_check_true)

theorem price10906 : RankThreeLowModel.test 10906 = true := Levine.RankThreeCachedPrices.sound 10906 (by kernel_check_true)

theorem price10907 : RankThreeLowModel.test 10907 = true := Levine.RankThreeCachedPrices.sound 10907 (by kernel_check_true)

theorem price10908 : RankThreeLowModel.test 10908 = true := Levine.RankThreeCachedPrices.sound 10908 (by kernel_check_true)

theorem price10909 : RankThreeLowModel.test 10909 = true := Levine.RankThreeCachedPrices.sound 10909 (by kernel_check_true)

theorem price10910 : RankThreeLowModel.test 10910 = true := Levine.RankThreeCachedPrices.sound 10910 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
