import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45050 : RankThreeLowModel.test 45050 = true := by kernel_check_true

theorem price45051 : RankThreeLowModel.test 45051 = true := by kernel_check_true

theorem price45052 : RankThreeLowModel.test 45052 = true := by kernel_check_true

theorem price45053 : RankThreeLowModel.test 45053 = true := by kernel_check_true


end Levine.RankThreeLowCharts.Chart1024
