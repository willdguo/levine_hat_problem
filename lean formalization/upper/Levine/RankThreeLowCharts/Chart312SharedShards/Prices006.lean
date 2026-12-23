import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20501 : RankThreeLowModel.test 20501 = true := Levine.RankThreeCachedPrices.sound 20501 (by kernel_check_true)

theorem price20502 : RankThreeLowModel.test 20502 = true := Levine.RankThreeCachedPrices.sound 20502 (by kernel_check_true)

theorem price20503 : RankThreeLowModel.test 20503 = true := Levine.RankThreeCachedPrices.sound 20503 (by kernel_check_true)

theorem price20504 : RankThreeLowModel.test 20504 = true := Levine.RankThreeCachedPrices.sound 20504 (by kernel_check_true)

theorem price20505 : RankThreeLowModel.test 20505 = true := Levine.RankThreeCachedPrices.sound 20505 (by kernel_check_true)

theorem price20506 : RankThreeLowModel.test 20506 = true := Levine.RankThreeCachedPrices.sound 20506 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart312
