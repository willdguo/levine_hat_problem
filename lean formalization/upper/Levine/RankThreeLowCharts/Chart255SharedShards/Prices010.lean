import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17521 : RankThreeLowModel.test 17521 = true := Levine.RankThreeCachedPrices.sound 17521 (by kernel_check_true)

theorem price17522 : RankThreeLowModel.test 17522 = true := Levine.RankThreeCachedPrices.sound 17522 (by kernel_check_true)

theorem price17523 : RankThreeLowModel.test 17523 = true := Levine.RankThreeCachedPrices.sound 17523 (by kernel_check_true)

theorem price17524 : RankThreeLowModel.test 17524 = true := Levine.RankThreeCachedPrices.sound 17524 (by kernel_check_true)

theorem price17525 : RankThreeLowModel.test 17525 = true := Levine.RankThreeCachedPrices.sound 17525 (by kernel_check_true)

theorem price17526 : RankThreeLowModel.test 17526 = true := Levine.RankThreeCachedPrices.sound 17526 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart255
