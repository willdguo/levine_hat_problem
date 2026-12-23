import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68683 : moveTest 68683 = true := by kernel_check_true
private theorem target68683 : target (flat 68683) = 24128 := of_decide_eq_true (by kernel_check_true)

private theorem move68684 : moveTest 68684 = true := by kernel_check_true
private theorem target68684 : target (flat 68684) = 24131 := of_decide_eq_true (by kernel_check_true)

private theorem move68685 : moveTest 68685 = true := by kernel_check_true
private theorem target68685 : target (flat 68685) = 24132 := of_decide_eq_true (by kernel_check_true)

private theorem move68686 : moveTest 68686 = true := by kernel_check_true
private theorem target68686 : target (flat 68686) = 24134 := of_decide_eq_true (by kernel_check_true)

private theorem move68687 : moveTest 68687 = true := by kernel_check_true
private theorem target68687 : target (flat 68687) = 24114 := of_decide_eq_true (by kernel_check_true)

private theorem move68688 : moveTest 68688 = true := by kernel_check_true
private theorem target68688 : target (flat 68688) = 24146 := of_decide_eq_true (by kernel_check_true)

private theorem move68689 : moveTest 68689 = true := by kernel_check_true
private theorem target68689 : target (flat 68689) = 24135 := of_decide_eq_true (by kernel_check_true)

private theorem move68690 : moveTest 68690 = true := by kernel_check_true
private theorem target68690 : target (flat 68690) = 24164 := of_decide_eq_true (by kernel_check_true)

private theorem move68691 : moveTest 68691 = true := by kernel_check_true
private theorem target68691 : target (flat 68691) = 24174 := of_decide_eq_true (by kernel_check_true)

private theorem move68692 : moveTest 68692 = true := by kernel_check_true
private theorem target68692 : target (flat 68692) = 24133 := of_decide_eq_true (by kernel_check_true)

private theorem move68693 : moveTest 68693 = true := by kernel_check_true
private theorem target68693 : target (flat 68693) = 24111 := of_decide_eq_true (by kernel_check_true)

private theorem move68694 : moveTest 68694 = true := by kernel_check_true
private theorem target68694 : target (flat 68694) = 24143 := of_decide_eq_true (by kernel_check_true)

private theorem move68695 : moveTest 68695 = true := by kernel_check_true
private theorem target68695 : target (flat 68695) = 24121 := of_decide_eq_true (by kernel_check_true)

private theorem move68696 : moveTest 68696 = true := by kernel_check_true
private theorem target68696 : target (flat 68696) = 24120 := of_decide_eq_true (by kernel_check_true)

private theorem move68697 : moveTest 68697 = true := by kernel_check_true
private theorem target68697 : target (flat 68697) = 24147 := of_decide_eq_true (by kernel_check_true)

private theorem move68698 : moveTest 68698 = true := by kernel_check_true
private theorem target68698 : target (flat 68698) = 24153 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 68683 ≤ a) (hi : a < 68699) :
    CheckedAddress a := by
  have choice : a = 68683 ∨ a = 68684 ∨ a = 68685 ∨ a = 68686 ∨ a = 68687 ∨ a = 68688 ∨ a = 68689 ∨ a = 68690 ∨ a = 68691 ∨ a = 68692 ∨ a = 68693 ∨ a = 68694 ∨ a = 68695 ∨ a = 68696 ∨ a = 68697 ∨ a = 68698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68683]
    exact ⟨move68683, price24128⟩
  · unfold CheckedAddress
    rw [target68684]
    exact ⟨move68684, price24131⟩
  · unfold CheckedAddress
    rw [target68685]
    exact ⟨move68685, price24132⟩
  · unfold CheckedAddress
    rw [target68686]
    exact ⟨move68686, price24134⟩
  · unfold CheckedAddress
    rw [target68687]
    exact ⟨move68687, price24114⟩
  · unfold CheckedAddress
    rw [target68688]
    exact ⟨move68688, price24146⟩
  · unfold CheckedAddress
    rw [target68689]
    exact ⟨move68689, price24135⟩
  · unfold CheckedAddress
    rw [target68690]
    exact ⟨move68690, price24164⟩
  · unfold CheckedAddress
    rw [target68691]
    exact ⟨move68691, price24174⟩
  · unfold CheckedAddress
    rw [target68692]
    exact ⟨move68692, price24133⟩
  · unfold CheckedAddress
    rw [target68693]
    exact ⟨move68693, price24111⟩
  · unfold CheckedAddress
    rw [target68694]
    exact ⟨move68694, price24143⟩
  · unfold CheckedAddress
    rw [target68695]
    exact ⟨move68695, price24121⟩
  · unfold CheckedAddress
    rw [target68696]
    exact ⟨move68696, price24120⟩
  · unfold CheckedAddress
    rw [target68697]
    exact ⟨move68697, price24147⟩
  · unfold CheckedAddress
    rw [target68698]
    exact ⟨move68698, price24153⟩

end Levine.RankThreeLowCharts.Chart429
