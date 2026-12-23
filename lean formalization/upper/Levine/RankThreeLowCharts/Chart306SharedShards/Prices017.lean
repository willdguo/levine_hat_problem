import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price19911 : RankThreeLowModel.test 19911 = true := Levine.RankThreeCachedPrices.sound 19911 (by kernel_check_true)

theorem price19912 : RankThreeLowModel.test 19912 = true := Levine.RankThreeCachedPrices.sound 19912 (by kernel_check_true)

theorem price19913 : RankThreeLowModel.test 19913 = true := Levine.RankThreeCachedPrices.sound 19913 (by kernel_check_true)

theorem price19914 : RankThreeLowModel.test 19914 = true := Levine.RankThreeCachedPrices.sound 19914 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart306
