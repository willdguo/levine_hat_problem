import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6828 : RankThreeLowModel.test 6828 = true := Levine.RankThreeCachedPrices.sound 6828 (by kernel_check_true)

theorem price6829 : RankThreeLowModel.test 6829 = true := Levine.RankThreeCachedPrices.sound 6829 (by kernel_check_true)

theorem price6830 : RankThreeLowModel.test 6830 = true := Levine.RankThreeCachedPrices.sound 6830 (by kernel_check_true)

theorem price6831 : RankThreeLowModel.test 6831 = true := Levine.RankThreeCachedPrices.sound 6831 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart73
