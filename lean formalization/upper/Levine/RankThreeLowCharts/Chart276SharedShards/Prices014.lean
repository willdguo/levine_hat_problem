import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price18793 : RankThreeLowModel.test 18793 = true := Levine.RankThreeCachedPrices.sound 18793 (by kernel_check_true)

theorem price18794 : RankThreeLowModel.test 18794 = true := Levine.RankThreeCachedPrices.sound 18794 (by kernel_check_true)

theorem price18795 : RankThreeLowModel.test 18795 = true := Levine.RankThreeCachedPrices.sound 18795 (by kernel_check_true)

theorem price18796 : RankThreeLowModel.test 18796 = true := Levine.RankThreeCachedPrices.sound 18796 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart276
