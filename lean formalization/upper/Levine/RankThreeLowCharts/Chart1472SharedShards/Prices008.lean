import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50175 : RankThreeLowModel.test 50175 = true := Levine.RankThreeCachedPrices.sound 50175 (by kernel_check_true)

theorem price50176 : RankThreeLowModel.test 50176 = true := Levine.RankThreeCachedPrices.sound 50176 (by kernel_check_true)

theorem price50177 : RankThreeLowModel.test 50177 = true := Levine.RankThreeCachedPrices.sound 50177 (by kernel_check_true)

theorem price50178 : RankThreeLowModel.test 50178 = true := Levine.RankThreeCachedPrices.sound 50178 (by kernel_check_true)

theorem price50179 : RankThreeLowModel.test 50179 = true := Levine.RankThreeCachedPrices.sound 50179 (by kernel_check_true)

theorem price50180 : RankThreeLowModel.test 50180 = true := Levine.RankThreeCachedPrices.sound 50180 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
