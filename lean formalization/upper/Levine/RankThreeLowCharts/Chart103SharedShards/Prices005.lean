import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price10875 : RankThreeLowModel.test 10875 = true := Levine.RankThreeCachedPrices.sound 10875 (by kernel_check_true)

theorem price10876 : RankThreeLowModel.test 10876 = true := Levine.RankThreeCachedPrices.sound 10876 (by kernel_check_true)

theorem price10877 : RankThreeLowModel.test 10877 = true := Levine.RankThreeCachedPrices.sound 10877 (by kernel_check_true)

theorem price10878 : RankThreeLowModel.test 10878 = true := Levine.RankThreeCachedPrices.sound 10878 (by kernel_check_true)

theorem price10879 : RankThreeLowModel.test 10879 = true := Levine.RankThreeCachedPrices.sound 10879 (by kernel_check_true)

theorem price10880 : RankThreeLowModel.test 10880 = true := Levine.RankThreeCachedPrices.sound 10880 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart103
