import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17503 : RankThreeLowModel.test 17503 = true := Levine.RankThreeCachedPrices.sound 17503 (by kernel_check_true)

theorem price17504 : RankThreeLowModel.test 17504 = true := Levine.RankThreeCachedPrices.sound 17504 (by kernel_check_true)

theorem price17505 : RankThreeLowModel.test 17505 = true := Levine.RankThreeCachedPrices.sound 17505 (by kernel_check_true)

theorem price17506 : RankThreeLowModel.test 17506 = true := Levine.RankThreeCachedPrices.sound 17506 (by kernel_check_true)

theorem price17507 : RankThreeLowModel.test 17507 = true := Levine.RankThreeCachedPrices.sound 17507 (by kernel_check_true)

theorem price17508 : RankThreeLowModel.test 17508 = true := Levine.RankThreeCachedPrices.sound 17508 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart255
