import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68715 : moveTest 68715 = true := by kernel_check_true
private theorem target68715 : target (flat 68715) = 24187 := of_decide_eq_true (by kernel_check_true)

private theorem move68716 : moveTest 68716 = true := by kernel_check_true
private theorem target68716 : target (flat 68716) = 24191 := of_decide_eq_true (by kernel_check_true)

private theorem move68717 : moveTest 68717 = true := by kernel_check_true
private theorem target68717 : target (flat 68717) = 24170 := of_decide_eq_true (by kernel_check_true)

private theorem move68718 : moveTest 68718 = true := by kernel_check_true
private theorem target68718 : target (flat 68718) = 24135 := of_decide_eq_true (by kernel_check_true)

private theorem move68719 : moveTest 68719 = true := by kernel_check_true
private theorem target68719 : target (flat 68719) = 24152 := of_decide_eq_true (by kernel_check_true)

private theorem move68720 : moveTest 68720 = true := by kernel_check_true
private theorem target68720 : target (flat 68720) = 24161 := of_decide_eq_true (by kernel_check_true)

private theorem move68721 : moveTest 68721 = true := by kernel_check_true
private theorem target68721 : target (flat 68721) = 24140 := of_decide_eq_true (by kernel_check_true)

private theorem move68722 : moveTest 68722 = true := by kernel_check_true
private theorem target68722 : target (flat 68722) = 24158 := of_decide_eq_true (by kernel_check_true)

private theorem move68723 : moveTest 68723 = true := by kernel_check_true
private theorem target68723 : target (flat 68723) = 24171 := of_decide_eq_true (by kernel_check_true)

private theorem move68724 : moveTest 68724 = true := by kernel_check_true
private theorem target68724 : target (flat 68724) = 24148 := of_decide_eq_true (by kernel_check_true)

private theorem move68725 : moveTest 68725 = true := by kernel_check_true
private theorem target68725 : target (flat 68725) = 24154 := of_decide_eq_true (by kernel_check_true)

private theorem move68726 : moveTest 68726 = true := by kernel_check_true
private theorem target68726 : target (flat 68726) = 24112 := of_decide_eq_true (by kernel_check_true)

private theorem move68727 : moveTest 68727 = true := by kernel_check_true
private theorem target68727 : target (flat 68727) = 24144 := of_decide_eq_true (by kernel_check_true)

private theorem move68728 : moveTest 68728 = true := by kernel_check_true
private theorem target68728 : target (flat 68728) = 24127 := of_decide_eq_true (by kernel_check_true)

private theorem move68729 : moveTest 68729 = true := by kernel_check_true
private theorem target68729 : target (flat 68729) = 24126 := of_decide_eq_true (by kernel_check_true)

private theorem move68730 : moveTest 68730 = true := by kernel_check_true
private theorem target68730 : target (flat 68730) = 24162 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 68715 ≤ a) (hi : a < 68731) :
    CheckedAddress a := by
  have choice : a = 68715 ∨ a = 68716 ∨ a = 68717 ∨ a = 68718 ∨ a = 68719 ∨ a = 68720 ∨ a = 68721 ∨ a = 68722 ∨ a = 68723 ∨ a = 68724 ∨ a = 68725 ∨ a = 68726 ∨ a = 68727 ∨ a = 68728 ∨ a = 68729 ∨ a = 68730 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68715]
    exact ⟨move68715, price24187⟩
  · unfold CheckedAddress
    rw [target68716]
    exact ⟨move68716, price24191⟩
  · unfold CheckedAddress
    rw [target68717]
    exact ⟨move68717, price24170⟩
  · unfold CheckedAddress
    rw [target68718]
    exact ⟨move68718, price24135⟩
  · unfold CheckedAddress
    rw [target68719]
    exact ⟨move68719, price24152⟩
  · unfold CheckedAddress
    rw [target68720]
    exact ⟨move68720, price24161⟩
  · unfold CheckedAddress
    rw [target68721]
    exact ⟨move68721, price24140⟩
  · unfold CheckedAddress
    rw [target68722]
    exact ⟨move68722, price24158⟩
  · unfold CheckedAddress
    rw [target68723]
    exact ⟨move68723, price24171⟩
  · unfold CheckedAddress
    rw [target68724]
    exact ⟨move68724, price24148⟩
  · unfold CheckedAddress
    rw [target68725]
    exact ⟨move68725, price24154⟩
  · unfold CheckedAddress
    rw [target68726]
    exact ⟨move68726, price24112⟩
  · unfold CheckedAddress
    rw [target68727]
    exact ⟨move68727, price24144⟩
  · unfold CheckedAddress
    rw [target68728]
    exact ⟨move68728, price24127⟩
  · unfold CheckedAddress
    rw [target68729]
    exact ⟨move68729, price24126⟩
  · unfold CheckedAddress
    rw [target68730]
    exact ⟨move68730, price24162⟩

end Levine.RankThreeLowCharts.Chart429
