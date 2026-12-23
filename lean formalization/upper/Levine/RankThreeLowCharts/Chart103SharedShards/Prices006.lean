import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10881 : RankThreeLowModel.test 10881 = true := Levine.RankThreeCachedPrices.sound 10881 (by kernel_check_true)

theorem price10882 : RankThreeLowModel.test 10882 = true := Levine.RankThreeCachedPrices.sound 10882 (by kernel_check_true)

theorem price10883 : RankThreeLowModel.test 10883 = true := Levine.RankThreeCachedPrices.sound 10883 (by kernel_check_true)

theorem price10884 : RankThreeLowModel.test 10884 = true := Levine.RankThreeCachedPrices.sound 10884 (by kernel_check_true)

theorem price10885 : RankThreeLowModel.test 10885 = true := Levine.RankThreeCachedPrices.sound 10885 (by kernel_check_true)

theorem price10886 : RankThreeLowModel.test 10886 = true := Levine.RankThreeCachedPrices.sound 10886 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
