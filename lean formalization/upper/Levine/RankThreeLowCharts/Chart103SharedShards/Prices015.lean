import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10935 : RankThreeLowModel.test 10935 = true := Levine.RankThreeCachedPrices.sound 10935 (by kernel_check_true)

theorem price10936 : RankThreeLowModel.test 10936 = true := Levine.RankThreeCachedPrices.sound 10936 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
