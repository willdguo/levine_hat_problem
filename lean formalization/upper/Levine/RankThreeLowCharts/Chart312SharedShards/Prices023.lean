import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20603 : RankThreeLowModel.test 20603 = true := Levine.RankThreeCachedPrices.sound 20603 (by kernel_check_true)

theorem price20604 : RankThreeLowModel.test 20604 = true := Levine.RankThreeCachedPrices.sound 20604 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart312
