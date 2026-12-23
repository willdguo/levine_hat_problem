import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price24111 : RankThreeLowModel.test 24111 = true := Levine.RankThreeCachedPrices.sound 24111 (by kernel_check_true)

theorem price24112 : RankThreeLowModel.test 24112 = true := Levine.RankThreeCachedPrices.sound 24112 (by kernel_check_true)

theorem price24113 : RankThreeLowModel.test 24113 = true := Levine.RankThreeCachedPrices.sound 24113 (by kernel_check_true)

theorem price24114 : RankThreeLowModel.test 24114 = true := Levine.RankThreeCachedPrices.sound 24114 (by kernel_check_true)

theorem price24115 : RankThreeLowModel.test 24115 = true := Levine.RankThreeCachedPrices.sound 24115 (by kernel_check_true)

theorem price24116 : RankThreeLowModel.test 24116 = true := Levine.RankThreeCachedPrices.sound 24116 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart429
