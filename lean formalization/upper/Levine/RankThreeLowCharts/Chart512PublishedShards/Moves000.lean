import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80418 : moveTest 80418 = true := by kernel_check_true
theorem target80418 : target (flat 80418) = 30794 := of_decide_eq_true (by kernel_check_true)
theorem move80419 : moveTest 80419 = true := by kernel_check_true
theorem target80419 : target (flat 80419) = 30796 := of_decide_eq_true (by kernel_check_true)
theorem move80420 : moveTest 80420 = true := by kernel_check_true
theorem target80420 : target (flat 80420) = 30792 := of_decide_eq_true (by kernel_check_true)
theorem move80421 : moveTest 80421 = true := by kernel_check_true
theorem target80421 : target (flat 80421) = 30793 := of_decide_eq_true (by kernel_check_true)
theorem move80422 : moveTest 80422 = true := by kernel_check_true
theorem target80422 : target (flat 80422) = 30809 := of_decide_eq_true (by kernel_check_true)
theorem move80423 : moveTest 80423 = true := by kernel_check_true
theorem target80423 : target (flat 80423) = 30808 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
