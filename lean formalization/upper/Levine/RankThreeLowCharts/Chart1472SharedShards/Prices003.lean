import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50145 : RankThreeLowModel.test 50145 = true := Levine.RankThreeCachedPrices.sound 50145 (by kernel_check_true)

theorem price50146 : RankThreeLowModel.test 50146 = true := Levine.RankThreeCachedPrices.sound 50146 (by kernel_check_true)

theorem price50147 : RankThreeLowModel.test 50147 = true := Levine.RankThreeCachedPrices.sound 50147 (by kernel_check_true)

theorem price50148 : RankThreeLowModel.test 50148 = true := Levine.RankThreeCachedPrices.sound 50148 (by kernel_check_true)

theorem price50149 : RankThreeLowModel.test 50149 = true := Levine.RankThreeCachedPrices.sound 50149 (by kernel_check_true)

theorem price50150 : RankThreeLowModel.test 50150 = true := Levine.RankThreeCachedPrices.sound 50150 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
