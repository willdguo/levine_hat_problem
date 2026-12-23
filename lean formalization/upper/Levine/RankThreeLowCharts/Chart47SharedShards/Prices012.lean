import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price3920 : RankThreeLowModel.test 3920 = true := Levine.RankThreeCachedPrices.sound 3920 (by kernel_check_true)

theorem price3921 : RankThreeLowModel.test 3921 = true := Levine.RankThreeCachedPrices.sound 3921 (by kernel_check_true)

theorem price3922 : RankThreeLowModel.test 3922 = true := Levine.RankThreeCachedPrices.sound 3922 (by kernel_check_true)

theorem price3923 : RankThreeLowModel.test 3923 = true := Levine.RankThreeCachedPrices.sound 3923 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart47
