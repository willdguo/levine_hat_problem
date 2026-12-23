import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68627 : moveTest 68627 = true := by kernel_check_true
private theorem target68627 : target (flat 68627) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68628 : moveTest 68628 = true := by kernel_check_true
private theorem target68628 : target (flat 68628) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68629 : moveTest 68629 = true := by kernel_check_true
private theorem target68629 : target (flat 68629) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68630 : moveTest 68630 = true := by kernel_check_true
private theorem target68630 : target (flat 68630) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68631 : moveTest 68631 = true := by kernel_check_true
private theorem target68631 : target (flat 68631) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68632 : moveTest 68632 = true := by kernel_check_true
private theorem target68632 : target (flat 68632) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68633 : moveTest 68633 = true := by kernel_check_true
private theorem target68633 : target (flat 68633) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68634 : moveTest 68634 = true := by kernel_check_true
private theorem target68634 : target (flat 68634) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves79 (a : ℕ) (lo : 68627 ≤ a) (hi : a < 68635) :
    CheckedAddress a := by
  have choice : a = 68627 ∨ a = 68628 ∨ a = 68629 ∨ a = 68630 ∨ a = 68631 ∨ a = 68632 ∨ a = 68633 ∨ a = 68634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68627]
    exact ⟨move68627, price24107⟩
  · unfold CheckedAddress
    rw [target68628]
    exact ⟨move68628, price24107⟩
  · unfold CheckedAddress
    rw [target68629]
    exact ⟨move68629, price24091⟩
  · unfold CheckedAddress
    rw [target68630]
    exact ⟨move68630, price24091⟩
  · unfold CheckedAddress
    rw [target68631]
    exact ⟨move68631, price24085⟩
  · unfold CheckedAddress
    rw [target68632]
    exact ⟨move68632, price24110⟩
  · unfold CheckedAddress
    rw [target68633]
    exact ⟨move68633, price24108⟩
  · unfold CheckedAddress
    rw [target68634]
    exact ⟨move68634, price24108⟩

end Levine.RankThreeLowCharts.Chart428
