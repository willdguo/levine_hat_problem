import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45007 : RankThreeLowModel.test 45007 = true := Levine.RankThreeCachedPrices.sound 45007 (by kernel_check_true)

theorem price45008 : RankThreeLowModel.test 45008 = true := Levine.RankThreeCachedPrices.sound 45008 (by kernel_check_true)

theorem price45009 : RankThreeLowModel.test 45009 = true := Levine.RankThreeCachedPrices.sound 45009 (by kernel_check_true)

theorem price45010 : RankThreeLowModel.test 45010 = true := Levine.RankThreeCachedPrices.sound 45010 (by kernel_check_true)

theorem price45011 : RankThreeLowModel.test 45011 = true := Levine.RankThreeCachedPrices.sound 45011 (by kernel_check_true)

theorem price45012 : RankThreeLowModel.test 45012 = true := Levine.RankThreeCachedPrices.sound 45012 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1018
