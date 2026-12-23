import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17485 : RankThreeLowModel.test 17485 = true := Levine.RankThreeCachedPrices.sound 17485 (by kernel_check_true)

theorem price17486 : RankThreeLowModel.test 17486 = true := Levine.RankThreeCachedPrices.sound 17486 (by kernel_check_true)

theorem price17487 : RankThreeLowModel.test 17487 = true := Levine.RankThreeCachedPrices.sound 17487 (by kernel_check_true)

theorem price17488 : RankThreeLowModel.test 17488 = true := Levine.RankThreeCachedPrices.sound 17488 (by kernel_check_true)

theorem price17489 : RankThreeLowModel.test 17489 = true := Levine.RankThreeCachedPrices.sound 17489 (by kernel_check_true)

theorem price17490 : RankThreeLowModel.test 17490 = true := Levine.RankThreeCachedPrices.sound 17490 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart255
