import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price22653 : RankThreeLowModel.test 22653 = true := Levine.RankThreeCachedPrices.sound 22653 (by kernel_check_true)

theorem price22654 : RankThreeLowModel.test 22654 = true := Levine.RankThreeCachedPrices.sound 22654 (by kernel_check_true)

theorem price22655 : RankThreeLowModel.test 22655 = true := Levine.RankThreeCachedPrices.sound 22655 (by kernel_check_true)

theorem price22656 : RankThreeLowModel.test 22656 = true := Levine.RankThreeCachedPrices.sound 22656 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart373
