import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10923 : RankThreeLowModel.test 10923 = true := Levine.RankThreeCachedPrices.sound 10923 (by kernel_check_true)

theorem price10924 : RankThreeLowModel.test 10924 = true := Levine.RankThreeCachedPrices.sound 10924 (by kernel_check_true)

theorem price10925 : RankThreeLowModel.test 10925 = true := Levine.RankThreeCachedPrices.sound 10925 (by kernel_check_true)

theorem price10926 : RankThreeLowModel.test 10926 = true := Levine.RankThreeCachedPrices.sound 10926 (by kernel_check_true)

theorem price10927 : RankThreeLowModel.test 10927 = true := Levine.RankThreeCachedPrices.sound 10927 (by kernel_check_true)

theorem price10928 : RankThreeLowModel.test 10928 = true := Levine.RankThreeCachedPrices.sound 10928 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
