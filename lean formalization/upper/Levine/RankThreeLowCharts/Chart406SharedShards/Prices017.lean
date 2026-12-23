import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price23896 : RankThreeLowModel.test 23896 = true := Levine.RankThreeCachedPrices.sound 23896 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart406
