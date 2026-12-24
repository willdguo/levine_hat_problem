import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move104314 : moveTest 104314 = true := by kernel_check_true
theorem target104314 : target (flat 104314) = 45047 := of_decide_eq_true (by kernel_check_true)
theorem move104315 : moveTest 104315 = true := by kernel_check_true
theorem target104315 : target (flat 104315) = 45043 := of_decide_eq_true (by kernel_check_true)
theorem move104316 : moveTest 104316 = true := by kernel_check_true
theorem target104316 : target (flat 104316) = 45054 := of_decide_eq_true (by kernel_check_true)
theorem move104317 : moveTest 104317 = true := by kernel_check_true
theorem target104317 : target (flat 104317) = 45039 := of_decide_eq_true (by kernel_check_true)
theorem move104318 : moveTest 104318 = true := by kernel_check_true
theorem target104318 : target (flat 104318) = 45042 := of_decide_eq_true (by kernel_check_true)
theorem move104319 : moveTest 104319 = true := by kernel_check_true
theorem target104319 : target (flat 104319) = 45053 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart1024
