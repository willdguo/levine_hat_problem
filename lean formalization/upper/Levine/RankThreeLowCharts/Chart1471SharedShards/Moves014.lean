import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114731 : moveTest 114731 = true := by kernel_check_true
private theorem target114731 : target (flat 114731) = 50114 := of_decide_eq_true (by kernel_check_true)

private theorem move114732 : moveTest 114732 = true := by kernel_check_true
private theorem target114732 : target (flat 114732) = 50113 := of_decide_eq_true (by kernel_check_true)

private theorem move114733 : moveTest 114733 = true := by kernel_check_true
private theorem target114733 : target (flat 114733) = 50113 := of_decide_eq_true (by kernel_check_true)

private theorem move114734 : moveTest 114734 = true := by kernel_check_true
private theorem target114734 : target (flat 114734) = 50114 := of_decide_eq_true (by kernel_check_true)

private theorem move114735 : moveTest 114735 = true := by kernel_check_true
private theorem target114735 : target (flat 114735) = 50113 := of_decide_eq_true (by kernel_check_true)

private theorem move114736 : moveTest 114736 = true := by kernel_check_true
private theorem target114736 : target (flat 114736) = 50114 := of_decide_eq_true (by kernel_check_true)

private theorem move114737 : moveTest 114737 = true := by kernel_check_true
private theorem target114737 : target (flat 114737) = 50114 := of_decide_eq_true (by kernel_check_true)

private theorem move114738 : moveTest 114738 = true := by kernel_check_true
private theorem target114738 : target (flat 114738) = 50113 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 114731 ≤ a) (hi : a < 114739) :
    CheckedAddress a := by
  have choice : a = 114731 ∨ a = 114732 ∨ a = 114733 ∨ a = 114734 ∨ a = 114735 ∨ a = 114736 ∨ a = 114737 ∨ a = 114738 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114731]
    exact ⟨move114731, price50114⟩
  · unfold CheckedAddress
    rw [target114732]
    exact ⟨move114732, price50113⟩
  · unfold CheckedAddress
    rw [target114733]
    exact ⟨move114733, price50113⟩
  · unfold CheckedAddress
    rw [target114734]
    exact ⟨move114734, price50114⟩
  · unfold CheckedAddress
    rw [target114735]
    exact ⟨move114735, price50113⟩
  · unfold CheckedAddress
    rw [target114736]
    exact ⟨move114736, price50114⟩
  · unfold CheckedAddress
    rw [target114737]
    exact ⟨move114737, price50114⟩
  · unfold CheckedAddress
    rw [target114738]
    exact ⟨move114738, price50113⟩

end Levine.RankThreeLowCharts.Chart1471
