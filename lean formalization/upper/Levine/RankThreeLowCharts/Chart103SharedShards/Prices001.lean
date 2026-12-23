import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10851 : RankThreeLowModel.test 10851 = true := Levine.RankThreeCachedPrices.sound 10851 (by kernel_check_true)

theorem price10852 : RankThreeLowModel.test 10852 = true := Levine.RankThreeCachedPrices.sound 10852 (by kernel_check_true)

theorem price10853 : RankThreeLowModel.test 10853 = true := Levine.RankThreeCachedPrices.sound 10853 (by kernel_check_true)

theorem price10854 : RankThreeLowModel.test 10854 = true := Levine.RankThreeCachedPrices.sound 10854 (by kernel_check_true)

theorem price10855 : RankThreeLowModel.test 10855 = true := Levine.RankThreeCachedPrices.sound 10855 (by kernel_check_true)

theorem price10856 : RankThreeLowModel.test 10856 = true := Levine.RankThreeCachedPrices.sound 10856 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
