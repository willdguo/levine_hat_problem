import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50211 : RankThreeLowModel.test 50211 = true := Levine.RankThreeCachedPrices.sound 50211 (by kernel_check_true)

theorem price50212 : RankThreeLowModel.test 50212 = true := Levine.RankThreeCachedPrices.sound 50212 (by kernel_check_true)

theorem price50213 : RankThreeLowModel.test 50213 = true := Levine.RankThreeCachedPrices.sound 50213 (by kernel_check_true)

theorem price50214 : RankThreeLowModel.test 50214 = true := Levine.RankThreeCachedPrices.sound 50214 (by kernel_check_true)

theorem price50215 : RankThreeLowModel.test 50215 = true := Levine.RankThreeCachedPrices.sound 50215 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
