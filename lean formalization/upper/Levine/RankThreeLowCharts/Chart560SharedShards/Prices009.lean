import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price33201 : RankThreeLowModel.test 33201 = true := Levine.RankThreeCachedPrices.sound 33201 (by kernel_check_true)

theorem price33202 : RankThreeLowModel.test 33202 = true := Levine.RankThreeCachedPrices.sound 33202 (by kernel_check_true)

theorem price33203 : RankThreeLowModel.test 33203 = true := Levine.RankThreeCachedPrices.sound 33203 (by kernel_check_true)

theorem price33204 : RankThreeLowModel.test 33204 = true := Levine.RankThreeCachedPrices.sound 33204 (by kernel_check_true)

theorem price33205 : RankThreeLowModel.test 33205 = true := Levine.RankThreeCachedPrices.sound 33205 (by kernel_check_true)

theorem price33206 : RankThreeLowModel.test 33206 = true := Levine.RankThreeCachedPrices.sound 33206 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart560
