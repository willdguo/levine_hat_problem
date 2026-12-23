import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price50169 : RankThreeLowModel.test 50169 = true := Levine.RankThreeCachedPrices.sound 50169 (by kernel_check_true)

theorem price50170 : RankThreeLowModel.test 50170 = true := Levine.RankThreeCachedPrices.sound 50170 (by kernel_check_true)

theorem price50171 : RankThreeLowModel.test 50171 = true := Levine.RankThreeCachedPrices.sound 50171 (by kernel_check_true)

theorem price50172 : RankThreeLowModel.test 50172 = true := Levine.RankThreeCachedPrices.sound 50172 (by kernel_check_true)

theorem price50173 : RankThreeLowModel.test 50173 = true := Levine.RankThreeCachedPrices.sound 50173 (by kernel_check_true)

theorem price50174 : RankThreeLowModel.test 50174 = true := Levine.RankThreeCachedPrices.sound 50174 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1472
