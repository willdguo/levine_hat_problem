import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50051 : moveTest 50051 = true := by kernel_check_true
private theorem target50051 : target (flat 50051) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50052 : moveTest 50052 = true := by kernel_check_true
private theorem target50052 : target (flat 50052) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50053 : moveTest 50053 = true := by kernel_check_true
private theorem target50053 : target (flat 50053) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50054 : moveTest 50054 = true := by kernel_check_true
private theorem target50054 : target (flat 50054) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50055 : moveTest 50055 = true := by kernel_check_true
private theorem target50055 : target (flat 50055) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50056 : moveTest 50056 = true := by kernel_check_true
private theorem target50056 : target (flat 50056) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50057 : moveTest 50057 = true := by kernel_check_true
private theorem target50057 : target (flat 50057) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50058 : moveTest 50058 = true := by kernel_check_true
private theorem target50058 : target (flat 50058) = 17116 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 50051 ≤ a) (hi : a < 50059) :
    CheckedAddress a := by
  have choice : a = 50051 ∨ a = 50052 ∨ a = 50053 ∨ a = 50054 ∨ a = 50055 ∨ a = 50056 ∨ a = 50057 ∨ a = 50058 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50051]
    exact ⟨move50051, price17115⟩
  · unfold CheckedAddress
    rw [target50052]
    exact ⟨move50052, price17127⟩
  · unfold CheckedAddress
    rw [target50053]
    exact ⟨move50053, price17126⟩
  · unfold CheckedAddress
    rw [target50054]
    exact ⟨move50054, price17128⟩
  · unfold CheckedAddress
    rw [target50055]
    exact ⟨move50055, price17127⟩
  · unfold CheckedAddress
    rw [target50056]
    exact ⟨move50056, price17116⟩
  · unfold CheckedAddress
    rw [target50057]
    exact ⟨move50057, price17111⟩
  · unfold CheckedAddress
    rw [target50058]
    exact ⟨move50058, price17116⟩

end Levine.RankThreeLowCharts.Chart245
