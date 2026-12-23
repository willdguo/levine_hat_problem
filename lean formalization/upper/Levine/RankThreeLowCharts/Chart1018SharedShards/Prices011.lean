import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45025 : RankThreeLowModel.test 45025 = true := Levine.RankThreeCachedPrices.sound 45025 (by kernel_check_true)

theorem price45026 : RankThreeLowModel.test 45026 = true := Levine.RankThreeCachedPrices.sound 45026 (by kernel_check_true)

theorem price45027 : RankThreeLowModel.test 45027 = true := Levine.RankThreeCachedPrices.sound 45027 (by kernel_check_true)

theorem price45028 : RankThreeLowModel.test 45028 = true := Levine.RankThreeCachedPrices.sound 45028 (by kernel_check_true)

theorem price45029 : RankThreeLowModel.test 45029 = true := Levine.RankThreeCachedPrices.sound 45029 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1018
