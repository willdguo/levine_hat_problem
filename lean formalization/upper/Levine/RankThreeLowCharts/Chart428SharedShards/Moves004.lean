import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68027 : moveTest 68027 = true := by kernel_check_true
private theorem target68027 : target (flat 68027) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68028 : moveTest 68028 = true := by kernel_check_true
private theorem target68028 : target (flat 68028) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68029 : moveTest 68029 = true := by kernel_check_true
private theorem target68029 : target (flat 68029) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68030 : moveTest 68030 = true := by kernel_check_true
private theorem target68030 : target (flat 68030) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68031 : moveTest 68031 = true := by kernel_check_true
private theorem target68031 : target (flat 68031) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68032 : moveTest 68032 = true := by kernel_check_true
private theorem target68032 : target (flat 68032) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68033 : moveTest 68033 = true := by kernel_check_true
private theorem target68033 : target (flat 68033) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68034 : moveTest 68034 = true := by kernel_check_true
private theorem target68034 : target (flat 68034) = 24091 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 68027 ≤ a) (hi : a < 68035) :
    CheckedAddress a := by
  have choice : a = 68027 ∨ a = 68028 ∨ a = 68029 ∨ a = 68030 ∨ a = 68031 ∨ a = 68032 ∨ a = 68033 ∨ a = 68034 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68027]
    exact ⟨move68027, price24089⟩
  · unfold CheckedAddress
    rw [target68028]
    exact ⟨move68028, price24088⟩
  · unfold CheckedAddress
    rw [target68029]
    exact ⟨move68029, price24095⟩
  · unfold CheckedAddress
    rw [target68030]
    exact ⟨move68030, price24091⟩
  · unfold CheckedAddress
    rw [target68031]
    exact ⟨move68031, price24087⟩
  · unfold CheckedAddress
    rw [target68032]
    exact ⟨move68032, price24088⟩
  · unfold CheckedAddress
    rw [target68033]
    exact ⟨move68033, price24095⟩
  · unfold CheckedAddress
    rw [target68034]
    exact ⟨move68034, price24091⟩

end Levine.RankThreeLowCharts.Chart428
