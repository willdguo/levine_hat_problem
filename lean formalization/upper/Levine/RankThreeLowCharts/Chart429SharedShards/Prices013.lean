import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24189 : RankThreeLowModel.test 24189 = true := Levine.RankThreeCachedPrices.sound 24189 (by kernel_check_true)

theorem price24190 : RankThreeLowModel.test 24190 = true := Levine.RankThreeCachedPrices.sound 24190 (by kernel_check_true)

theorem price24191 : RankThreeLowModel.test 24191 = true := Levine.RankThreeCachedPrices.sound 24191 (by kernel_check_true)

theorem price24192 : RankThreeLowModel.test 24192 = true := Levine.RankThreeCachedPrices.sound 24192 (by kernel_check_true)

theorem price24193 : RankThreeLowModel.test 24193 = true := Levine.RankThreeCachedPrices.sound 24193 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart429
