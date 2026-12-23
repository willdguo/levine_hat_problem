import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57601 : moveTest 57601 = true := by kernel_check_true
private theorem target57601 : target (flat 57601) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57602 : moveTest 57602 = true := by kernel_check_true
private theorem target57602 : target (flat 57602) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57603 : moveTest 57603 = true := by kernel_check_true
private theorem target57603 : target (flat 57603) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57604 : moveTest 57604 = true := by kernel_check_true
private theorem target57604 : target (flat 57604) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57605 : moveTest 57605 = true := by kernel_check_true
private theorem target57605 : target (flat 57605) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57606 : moveTest 57606 = true := by kernel_check_true
private theorem target57606 : target (flat 57606) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57607 : moveTest 57607 = true := by kernel_check_true
private theorem target57607 : target (flat 57607) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57608 : moveTest 57608 = true := by kernel_check_true
private theorem target57608 : target (flat 57608) = 19061 := of_decide_eq_true (by kernel_check_true)

private theorem move57609 : moveTest 57609 = true := by kernel_check_true
private theorem target57609 : target (flat 57609) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57610 : moveTest 57610 = true := by kernel_check_true
private theorem target57610 : target (flat 57610) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57611 : moveTest 57611 = true := by kernel_check_true
private theorem target57611 : target (flat 57611) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57612 : moveTest 57612 = true := by kernel_check_true
private theorem target57612 : target (flat 57612) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57613 : moveTest 57613 = true := by kernel_check_true
private theorem target57613 : target (flat 57613) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57614 : moveTest 57614 = true := by kernel_check_true
private theorem target57614 : target (flat 57614) = 19051 := of_decide_eq_true (by kernel_check_true)

private theorem move57615 : moveTest 57615 = true := by kernel_check_true
private theorem target57615 : target (flat 57615) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57616 : moveTest 57616 = true := by kernel_check_true
private theorem target57616 : target (flat 57616) = 19085 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 57601 ≤ a) (hi : a < 57617) :
    CheckedAddress a := by
  have choice : a = 57601 ∨ a = 57602 ∨ a = 57603 ∨ a = 57604 ∨ a = 57605 ∨ a = 57606 ∨ a = 57607 ∨ a = 57608 ∨ a = 57609 ∨ a = 57610 ∨ a = 57611 ∨ a = 57612 ∨ a = 57613 ∨ a = 57614 ∨ a = 57615 ∨ a = 57616 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57601]
    exact ⟨move57601, price19061⟩
  · unfold CheckedAddress
    rw [target57602]
    exact ⟨move57602, price19067⟩
  · unfold CheckedAddress
    rw [target57603]
    exact ⟨move57603, price19051⟩
  · unfold CheckedAddress
    rw [target57604]
    exact ⟨move57604, price19061⟩
  · unfold CheckedAddress
    rw [target57605]
    exact ⟨move57605, price19067⟩
  · unfold CheckedAddress
    rw [target57606]
    exact ⟨move57606, price19067⟩
  · unfold CheckedAddress
    rw [target57607]
    exact ⟨move57607, price19061⟩
  · unfold CheckedAddress
    rw [target57608]
    exact ⟨move57608, price19061⟩
  · unfold CheckedAddress
    rw [target57609]
    exact ⟨move57609, price19069⟩
  · unfold CheckedAddress
    rw [target57610]
    exact ⟨move57610, price19053⟩
  · unfold CheckedAddress
    rw [target57611]
    exact ⟨move57611, price19051⟩
  · unfold CheckedAddress
    rw [target57612]
    exact ⟨move57612, price19069⟩
  · unfold CheckedAddress
    rw [target57613]
    exact ⟨move57613, price19053⟩
  · unfold CheckedAddress
    rw [target57614]
    exact ⟨move57614, price19051⟩
  · unfold CheckedAddress
    rw [target57615]
    exact ⟨move57615, price19085⟩
  · unfold CheckedAddress
    rw [target57616]
    exact ⟨move57616, price19085⟩

end Levine.RankThreeLowCharts.Chart286
