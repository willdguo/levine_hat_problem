import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17509 : RankThreeLowModel.test 17509 = true := Levine.RankThreeCachedPrices.sound 17509 (by kernel_check_true)

theorem price17510 : RankThreeLowModel.test 17510 = true := Levine.RankThreeCachedPrices.sound 17510 (by kernel_check_true)

theorem price17511 : RankThreeLowModel.test 17511 = true := Levine.RankThreeCachedPrices.sound 17511 (by kernel_check_true)

theorem price17512 : RankThreeLowModel.test 17512 = true := Levine.RankThreeCachedPrices.sound 17512 (by kernel_check_true)

theorem price17513 : RankThreeLowModel.test 17513 = true := Levine.RankThreeCachedPrices.sound 17513 (by kernel_check_true)

theorem price17514 : RankThreeLowModel.test 17514 = true := Levine.RankThreeCachedPrices.sound 17514 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart255
