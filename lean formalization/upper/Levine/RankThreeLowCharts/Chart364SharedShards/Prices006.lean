import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21222 : RankThreeLowModel.test 21222 = true := Levine.RankThreeCachedPrices.sound 21222 (by kernel_check_true)

theorem price21223 : RankThreeLowModel.test 21223 = true := Levine.RankThreeCachedPrices.sound 21223 (by kernel_check_true)

theorem price21224 : RankThreeLowModel.test 21224 = true := Levine.RankThreeCachedPrices.sound 21224 (by kernel_check_true)

theorem price21225 : RankThreeLowModel.test 21225 = true := Levine.RankThreeCachedPrices.sound 21225 (by kernel_check_true)

theorem price21226 : RankThreeLowModel.test 21226 = true := Levine.RankThreeCachedPrices.sound 21226 (by kernel_check_true)

theorem price21227 : RankThreeLowModel.test 21227 = true := Levine.RankThreeCachedPrices.sound 21227 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
