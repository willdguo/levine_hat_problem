import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50139 : RankThreeLowModel.test 50139 = true := Levine.RankThreeCachedPrices.sound 50139 (by kernel_check_true)

theorem price50140 : RankThreeLowModel.test 50140 = true := Levine.RankThreeCachedPrices.sound 50140 (by kernel_check_true)

theorem price50141 : RankThreeLowModel.test 50141 = true := Levine.RankThreeCachedPrices.sound 50141 (by kernel_check_true)

theorem price50142 : RankThreeLowModel.test 50142 = true := Levine.RankThreeCachedPrices.sound 50142 (by kernel_check_true)

theorem price50143 : RankThreeLowModel.test 50143 = true := Levine.RankThreeCachedPrices.sound 50143 (by kernel_check_true)

theorem price50144 : RankThreeLowModel.test 50144 = true := Levine.RankThreeCachedPrices.sound 50144 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
