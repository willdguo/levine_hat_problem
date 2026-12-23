import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21240 : RankThreeLowModel.test 21240 = true := Levine.RankThreeCachedPrices.sound 21240 (by kernel_check_true)

theorem price21241 : RankThreeLowModel.test 21241 = true := Levine.RankThreeCachedPrices.sound 21241 (by kernel_check_true)

theorem price21242 : RankThreeLowModel.test 21242 = true := Levine.RankThreeCachedPrices.sound 21242 (by kernel_check_true)

theorem price21243 : RankThreeLowModel.test 21243 = true := Levine.RankThreeCachedPrices.sound 21243 (by kernel_check_true)

theorem price21244 : RankThreeLowModel.test 21244 = true := Levine.RankThreeCachedPrices.sound 21244 (by kernel_check_true)

theorem price21245 : RankThreeLowModel.test 21245 = true := Levine.RankThreeCachedPrices.sound 21245 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart364
