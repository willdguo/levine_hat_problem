import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17002 : RankThreeLowModel.test 17002 = true := Levine.RankThreeCachedPrices.sound 17002 (by kernel_check_true)

theorem price17003 : RankThreeLowModel.test 17003 = true := Levine.RankThreeCachedPrices.sound 17003 (by kernel_check_true)

theorem price17004 : RankThreeLowModel.test 17004 = true := Levine.RankThreeCachedPrices.sound 17004 (by kernel_check_true)

theorem price17005 : RankThreeLowModel.test 17005 = true := Levine.RankThreeCachedPrices.sound 17005 (by kernel_check_true)

theorem price17006 : RankThreeLowModel.test 17006 = true := Levine.RankThreeCachedPrices.sound 17006 (by kernel_check_true)

theorem price17007 : RankThreeLowModel.test 17007 = true := Levine.RankThreeCachedPrices.sound 17007 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart239
