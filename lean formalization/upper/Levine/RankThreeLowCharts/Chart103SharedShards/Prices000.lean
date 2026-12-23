import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10845 : RankThreeLowModel.test 10845 = true := Levine.RankThreeCachedPrices.sound 10845 (by kernel_check_true)

theorem price10846 : RankThreeLowModel.test 10846 = true := Levine.RankThreeCachedPrices.sound 10846 (by kernel_check_true)

theorem price10847 : RankThreeLowModel.test 10847 = true := Levine.RankThreeCachedPrices.sound 10847 (by kernel_check_true)

theorem price10848 : RankThreeLowModel.test 10848 = true := Levine.RankThreeCachedPrices.sound 10848 (by kernel_check_true)

theorem price10849 : RankThreeLowModel.test 10849 = true := Levine.RankThreeCachedPrices.sound 10849 (by kernel_check_true)

theorem price10850 : RankThreeLowModel.test 10850 = true := Levine.RankThreeCachedPrices.sound 10850 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
