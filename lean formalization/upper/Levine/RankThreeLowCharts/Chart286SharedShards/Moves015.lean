import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57713 : moveTest 57713 = true := by kernel_check_true
private theorem target57713 : target (flat 57713) = 19030 := of_decide_eq_true (by kernel_check_true)

private theorem move57714 : moveTest 57714 = true := by kernel_check_true
private theorem target57714 : target (flat 57714) = 19041 := of_decide_eq_true (by kernel_check_true)

private theorem move57715 : moveTest 57715 = true := by kernel_check_true
private theorem target57715 : target (flat 57715) = 19048 := of_decide_eq_true (by kernel_check_true)

private theorem move57716 : moveTest 57716 = true := by kernel_check_true
private theorem target57716 : target (flat 57716) = 19048 := of_decide_eq_true (by kernel_check_true)

private theorem move57717 : moveTest 57717 = true := by kernel_check_true
private theorem target57717 : target (flat 57717) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57718 : moveTest 57718 = true := by kernel_check_true
private theorem target57718 : target (flat 57718) = 19080 := of_decide_eq_true (by kernel_check_true)

private theorem move57719 : moveTest 57719 = true := by kernel_check_true
private theorem target57719 : target (flat 57719) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57720 : moveTest 57720 = true := by kernel_check_true
private theorem target57720 : target (flat 57720) = 19078 := of_decide_eq_true (by kernel_check_true)

private theorem move57721 : moveTest 57721 = true := by kernel_check_true
private theorem target57721 : target (flat 57721) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57722 : moveTest 57722 = true := by kernel_check_true
private theorem target57722 : target (flat 57722) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57723 : moveTest 57723 = true := by kernel_check_true
private theorem target57723 : target (flat 57723) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57724 : moveTest 57724 = true := by kernel_check_true
private theorem target57724 : target (flat 57724) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57725 : moveTest 57725 = true := by kernel_check_true
private theorem target57725 : target (flat 57725) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57726 : moveTest 57726 = true := by kernel_check_true
private theorem target57726 : target (flat 57726) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57727 : moveTest 57727 = true := by kernel_check_true
private theorem target57727 : target (flat 57727) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57728 : moveTest 57728 = true := by kernel_check_true
private theorem target57728 : target (flat 57728) = 19047 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 57713 ≤ a) (hi : a < 57729) :
    CheckedAddress a := by
  have choice : a = 57713 ∨ a = 57714 ∨ a = 57715 ∨ a = 57716 ∨ a = 57717 ∨ a = 57718 ∨ a = 57719 ∨ a = 57720 ∨ a = 57721 ∨ a = 57722 ∨ a = 57723 ∨ a = 57724 ∨ a = 57725 ∨ a = 57726 ∨ a = 57727 ∨ a = 57728 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57713]
    exact ⟨move57713, price19030⟩
  · unfold CheckedAddress
    rw [target57714]
    exact ⟨move57714, price19041⟩
  · unfold CheckedAddress
    rw [target57715]
    exact ⟨move57715, price19048⟩
  · unfold CheckedAddress
    rw [target57716]
    exact ⟨move57716, price19048⟩
  · unfold CheckedAddress
    rw [target57717]
    exact ⟨move57717, price19080⟩
  · unfold CheckedAddress
    rw [target57718]
    exact ⟨move57718, price19080⟩
  · unfold CheckedAddress
    rw [target57719]
    exact ⟨move57719, price19078⟩
  · unfold CheckedAddress
    rw [target57720]
    exact ⟨move57720, price19078⟩
  · unfold CheckedAddress
    rw [target57721]
    exact ⟨move57721, price19039⟩
  · unfold CheckedAddress
    rw [target57722]
    exact ⟨move57722, price19039⟩
  · unfold CheckedAddress
    rw [target57723]
    exact ⟨move57723, price19034⟩
  · unfold CheckedAddress
    rw [target57724]
    exact ⟨move57724, price19046⟩
  · unfold CheckedAddress
    rw [target57725]
    exact ⟨move57725, price19034⟩
  · unfold CheckedAddress
    rw [target57726]
    exact ⟨move57726, price19046⟩
  · unfold CheckedAddress
    rw [target57727]
    exact ⟨move57727, price19047⟩
  · unfold CheckedAddress
    rw [target57728]
    exact ⟨move57728, price19047⟩

end Levine.RankThreeLowCharts.Chart286
