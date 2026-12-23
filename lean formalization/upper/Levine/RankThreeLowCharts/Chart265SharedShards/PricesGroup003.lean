import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price18310 : RankThreeLowModel.test 18310 = true := Levine.RankThreeCachedPrices.sound 18310 (by kernel_check_true)

theorem price18311 : RankThreeLowModel.test 18311 = true := Levine.RankThreeCachedPrices.sound 18311 (by kernel_check_true)

theorem price18312 : RankThreeLowModel.test 18312 = true := Levine.RankThreeCachedPrices.sound 18312 (by kernel_check_true)

theorem price18313 : RankThreeLowModel.test 18313 = true := Levine.RankThreeCachedPrices.sound 18313 (by kernel_check_true)

theorem price18314 : RankThreeLowModel.test 18314 = true := Levine.RankThreeCachedPrices.sound 18314 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart265
