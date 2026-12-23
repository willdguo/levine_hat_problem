import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45001 : RankThreeLowModel.test 45001 = true := Levine.RankThreeCachedPrices.sound 45001 (by kernel_check_true)

theorem price45002 : RankThreeLowModel.test 45002 = true := Levine.RankThreeCachedPrices.sound 45002 (by kernel_check_true)

theorem price45003 : RankThreeLowModel.test 45003 = true := Levine.RankThreeCachedPrices.sound 45003 (by kernel_check_true)

theorem price45004 : RankThreeLowModel.test 45004 = true := Levine.RankThreeCachedPrices.sound 45004 (by kernel_check_true)

theorem price45005 : RankThreeLowModel.test 45005 = true := Levine.RankThreeCachedPrices.sound 45005 (by kernel_check_true)

theorem price45006 : RankThreeLowModel.test 45006 = true := Levine.RankThreeCachedPrices.sound 45006 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1018
