import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10929 : RankThreeLowModel.test 10929 = true := Levine.RankThreeCachedPrices.sound 10929 (by kernel_check_true)

theorem price10930 : RankThreeLowModel.test 10930 = true := Levine.RankThreeCachedPrices.sound 10930 (by kernel_check_true)

theorem price10931 : RankThreeLowModel.test 10931 = true := Levine.RankThreeCachedPrices.sound 10931 (by kernel_check_true)

theorem price10932 : RankThreeLowModel.test 10932 = true := Levine.RankThreeCachedPrices.sound 10932 (by kernel_check_true)

theorem price10933 : RankThreeLowModel.test 10933 = true := Levine.RankThreeCachedPrices.sound 10933 (by kernel_check_true)

theorem price10934 : RankThreeLowModel.test 10934 = true := Levine.RankThreeCachedPrices.sound 10934 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
