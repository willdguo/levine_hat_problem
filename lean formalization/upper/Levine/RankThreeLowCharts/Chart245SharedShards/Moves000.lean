import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50027 : moveTest 50027 = true := by kernel_check_true
private theorem target50027 : target (flat 50027) = 17107 := of_decide_eq_true (by kernel_check_true)

private theorem move50028 : moveTest 50028 = true := by kernel_check_true
private theorem target50028 : target (flat 50028) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50029 : moveTest 50029 = true := by kernel_check_true
private theorem target50029 : target (flat 50029) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50030 : moveTest 50030 = true := by kernel_check_true
private theorem target50030 : target (flat 50030) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50031 : moveTest 50031 = true := by kernel_check_true
private theorem target50031 : target (flat 50031) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50032 : moveTest 50032 = true := by kernel_check_true
private theorem target50032 : target (flat 50032) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50033 : moveTest 50033 = true := by kernel_check_true
private theorem target50033 : target (flat 50033) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50034 : moveTest 50034 = true := by kernel_check_true
private theorem target50034 : target (flat 50034) = 17107 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 50027 ≤ a) (hi : a < 50035) :
    CheckedAddress a := by
  have choice : a = 50027 ∨ a = 50028 ∨ a = 50029 ∨ a = 50030 ∨ a = 50031 ∨ a = 50032 ∨ a = 50033 ∨ a = 50034 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50027]
    exact ⟨move50027, price17107⟩
  · unfold CheckedAddress
    rw [target50028]
    exact ⟨move50028, price17118⟩
  · unfold CheckedAddress
    rw [target50029]
    exact ⟨move50029, price17117⟩
  · unfold CheckedAddress
    rw [target50030]
    exact ⟨move50030, price17118⟩
  · unfold CheckedAddress
    rw [target50031]
    exact ⟨move50031, price17117⟩
  · unfold CheckedAddress
    rw [target50032]
    exact ⟨move50032, price17118⟩
  · unfold CheckedAddress
    rw [target50033]
    exact ⟨move50033, price17118⟩
  · unfold CheckedAddress
    rw [target50034]
    exact ⟨move50034, price17107⟩

end Levine.RankThreeLowCharts.Chart245
