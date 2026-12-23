import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6510 : RankThreeLowModel.test 6510 = true := Levine.RankThreeCachedPrices.sound 6510 (by kernel_check_true)

theorem price6511 : RankThreeLowModel.test 6511 = true := Levine.RankThreeCachedPrices.sound 6511 (by kernel_check_true)

theorem price6512 : RankThreeLowModel.test 6512 = true := Levine.RankThreeCachedPrices.sound 6512 (by kernel_check_true)

theorem price6513 : RankThreeLowModel.test 6513 = true := Levine.RankThreeCachedPrices.sound 6513 (by kernel_check_true)

theorem price6514 : RankThreeLowModel.test 6514 = true := Levine.RankThreeCachedPrices.sound 6514 (by kernel_check_true)

theorem price6515 : RankThreeLowModel.test 6515 = true := Levine.RankThreeCachedPrices.sound 6515 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
