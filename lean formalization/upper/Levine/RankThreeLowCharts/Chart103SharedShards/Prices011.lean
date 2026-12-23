import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10911 : RankThreeLowModel.test 10911 = true := Levine.RankThreeCachedPrices.sound 10911 (by kernel_check_true)

theorem price10912 : RankThreeLowModel.test 10912 = true := Levine.RankThreeCachedPrices.sound 10912 (by kernel_check_true)

theorem price10913 : RankThreeLowModel.test 10913 = true := Levine.RankThreeCachedPrices.sound 10913 (by kernel_check_true)

theorem price10914 : RankThreeLowModel.test 10914 = true := Levine.RankThreeCachedPrices.sound 10914 (by kernel_check_true)

theorem price10915 : RankThreeLowModel.test 10915 = true := Levine.RankThreeCachedPrices.sound 10915 (by kernel_check_true)

theorem price10916 : RankThreeLowModel.test 10916 = true := Levine.RankThreeCachedPrices.sound 10916 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
