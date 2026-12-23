import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17461 : RankThreeLowModel.test 17461 = true := Levine.RankThreeCachedPrices.sound 17461 (by kernel_check_true)

theorem price17462 : RankThreeLowModel.test 17462 = true := Levine.RankThreeCachedPrices.sound 17462 (by kernel_check_true)

theorem price17463 : RankThreeLowModel.test 17463 = true := Levine.RankThreeCachedPrices.sound 17463 (by kernel_check_true)

theorem price17464 : RankThreeLowModel.test 17464 = true := Levine.RankThreeCachedPrices.sound 17464 (by kernel_check_true)

theorem price17465 : RankThreeLowModel.test 17465 = true := Levine.RankThreeCachedPrices.sound 17465 (by kernel_check_true)

theorem price17466 : RankThreeLowModel.test 17466 = true := Levine.RankThreeCachedPrices.sound 17466 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart255
