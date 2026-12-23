import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price6498 : RankThreeLowModel.test 6498 = true := Levine.RankThreeCachedPrices.sound 6498 (by kernel_check_true)

theorem price6499 : RankThreeLowModel.test 6499 = true := Levine.RankThreeCachedPrices.sound 6499 (by kernel_check_true)

theorem price6500 : RankThreeLowModel.test 6500 = true := Levine.RankThreeCachedPrices.sound 6500 (by kernel_check_true)

theorem price6501 : RankThreeLowModel.test 6501 = true := Levine.RankThreeCachedPrices.sound 6501 (by kernel_check_true)

theorem price6502 : RankThreeLowModel.test 6502 = true := Levine.RankThreeCachedPrices.sound 6502 (by kernel_check_true)

theorem price6503 : RankThreeLowModel.test 6503 = true := Levine.RankThreeCachedPrices.sound 6503 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart61
