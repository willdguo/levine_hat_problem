import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price34556 : RankThreeLowModel.test 34556 = true := Levine.RankThreeCachedPrices.sound 34556 (by kernel_check_true)

theorem price34557 : RankThreeLowModel.test 34557 = true := Levine.RankThreeCachedPrices.sound 34557 (by kernel_check_true)

theorem price34558 : RankThreeLowModel.test 34558 = true := Levine.RankThreeCachedPrices.sound 34558 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart576
