import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price23800 : RankThreeLowModel.test 23800 = true := Levine.RankThreeCachedPrices.sound 23800 (by kernel_check_true)

theorem price23801 : RankThreeLowModel.test 23801 = true := Levine.RankThreeCachedPrices.sound 23801 (by kernel_check_true)

theorem price23802 : RankThreeLowModel.test 23802 = true := Levine.RankThreeCachedPrices.sound 23802 (by kernel_check_true)

theorem price23803 : RankThreeLowModel.test 23803 = true := Levine.RankThreeCachedPrices.sound 23803 (by kernel_check_true)

theorem price23804 : RankThreeLowModel.test 23804 = true := Levine.RankThreeCachedPrices.sound 23804 (by kernel_check_true)

theorem price23805 : RankThreeLowModel.test 23805 = true := Levine.RankThreeCachedPrices.sound 23805 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart406
