import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21198 : RankThreeLowModel.test 21198 = true := Levine.RankThreeCachedPrices.sound 21198 (by kernel_check_true)

theorem price21199 : RankThreeLowModel.test 21199 = true := Levine.RankThreeCachedPrices.sound 21199 (by kernel_check_true)

theorem price21200 : RankThreeLowModel.test 21200 = true := Levine.RankThreeCachedPrices.sound 21200 (by kernel_check_true)

theorem price21201 : RankThreeLowModel.test 21201 = true := Levine.RankThreeCachedPrices.sound 21201 (by kernel_check_true)

theorem price21202 : RankThreeLowModel.test 21202 = true := Levine.RankThreeCachedPrices.sound 21202 (by kernel_check_true)

theorem price21203 : RankThreeLowModel.test 21203 = true := Levine.RankThreeCachedPrices.sound 21203 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
