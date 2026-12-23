import Levine.RankThreeCachedPrices
import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17008 : RankThreeLowModel.test 17008 = true := Levine.RankThreeCachedPrices.sound 17008 (by kernel_check_true)

theorem price17009 : RankThreeLowModel.test 17009 = true := Levine.RankThreeCachedPrices.sound 17009 (by kernel_check_true)

theorem price17010 : RankThreeLowModel.test 17010 = true := Levine.RankThreeCachedPrices.sound 17010 (by kernel_check_true)

theorem price17011 : RankThreeLowModel.test 17011 = true := Levine.RankThreeCachedPrices.sound 17011 (by kernel_check_true)

theorem price17012 : RankThreeLowModel.test 17012 = true := Levine.RankThreeCachedPrices.sound 17012 (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart239
