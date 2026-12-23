import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104096 : moveTest 104096 = true := by kernel_check_true
private theorem target104096 : target (flat 104096) = 44965 := of_decide_eq_true (by kernel_check_true)

private theorem move104097 : moveTest 104097 = true := by kernel_check_true
private theorem target104097 : target (flat 104097) = 45002 := of_decide_eq_true (by kernel_check_true)

private theorem move104098 : moveTest 104098 = true := by kernel_check_true
private theorem target104098 : target (flat 104098) = 44977 := of_decide_eq_true (by kernel_check_true)

private theorem move104099 : moveTest 104099 = true := by kernel_check_true
private theorem target104099 : target (flat 104099) = 45005 := of_decide_eq_true (by kernel_check_true)

private theorem move104100 : moveTest 104100 = true := by kernel_check_true
private theorem target104100 : target (flat 104100) = 44965 := of_decide_eq_true (by kernel_check_true)

private theorem move104101 : moveTest 104101 = true := by kernel_check_true
private theorem target104101 : target (flat 104101) = 44977 := of_decide_eq_true (by kernel_check_true)

private theorem move104102 : moveTest 104102 = true := by kernel_check_true
private theorem target104102 : target (flat 104102) = 45005 := of_decide_eq_true (by kernel_check_true)

private theorem move104103 : moveTest 104103 = true := by kernel_check_true
private theorem target104103 : target (flat 104103) = 45002 := of_decide_eq_true (by kernel_check_true)

private theorem move104104 : moveTest 104104 = true := by kernel_check_true
private theorem target104104 : target (flat 104104) = 45020 := of_decide_eq_true (by kernel_check_true)

private theorem move104105 : moveTest 104105 = true := by kernel_check_true
private theorem target104105 : target (flat 104105) = 45020 := of_decide_eq_true (by kernel_check_true)

private theorem move104106 : moveTest 104106 = true := by kernel_check_true
private theorem target104106 : target (flat 104106) = 44974 := of_decide_eq_true (by kernel_check_true)

private theorem move104107 : moveTest 104107 = true := by kernel_check_true
private theorem target104107 : target (flat 104107) = 44974 := of_decide_eq_true (by kernel_check_true)

private theorem move104108 : moveTest 104108 = true := by kernel_check_true
private theorem target104108 : target (flat 104108) = 44966 := of_decide_eq_true (by kernel_check_true)

private theorem move104109 : moveTest 104109 = true := by kernel_check_true
private theorem target104109 : target (flat 104109) = 44978 := of_decide_eq_true (by kernel_check_true)

private theorem move104110 : moveTest 104110 = true := by kernel_check_true
private theorem target104110 : target (flat 104110) = 45004 := of_decide_eq_true (by kernel_check_true)

private theorem move104111 : moveTest 104111 = true := by kernel_check_true
private theorem target104111 : target (flat 104111) = 45006 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 104096 ≤ a) (hi : a < 104112) :
    CheckedAddress a := by
  have choice : a = 104096 ∨ a = 104097 ∨ a = 104098 ∨ a = 104099 ∨ a = 104100 ∨ a = 104101 ∨ a = 104102 ∨ a = 104103 ∨ a = 104104 ∨ a = 104105 ∨ a = 104106 ∨ a = 104107 ∨ a = 104108 ∨ a = 104109 ∨ a = 104110 ∨ a = 104111 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104096]
    exact ⟨move104096, price44965⟩
  · unfold CheckedAddress
    rw [target104097]
    exact ⟨move104097, price45002⟩
  · unfold CheckedAddress
    rw [target104098]
    exact ⟨move104098, price44977⟩
  · unfold CheckedAddress
    rw [target104099]
    exact ⟨move104099, price45005⟩
  · unfold CheckedAddress
    rw [target104100]
    exact ⟨move104100, price44965⟩
  · unfold CheckedAddress
    rw [target104101]
    exact ⟨move104101, price44977⟩
  · unfold CheckedAddress
    rw [target104102]
    exact ⟨move104102, price45005⟩
  · unfold CheckedAddress
    rw [target104103]
    exact ⟨move104103, price45002⟩
  · unfold CheckedAddress
    rw [target104104]
    exact ⟨move104104, price45020⟩
  · unfold CheckedAddress
    rw [target104105]
    exact ⟨move104105, price45020⟩
  · unfold CheckedAddress
    rw [target104106]
    exact ⟨move104106, price44974⟩
  · unfold CheckedAddress
    rw [target104107]
    exact ⟨move104107, price44974⟩
  · unfold CheckedAddress
    rw [target104108]
    exact ⟨move104108, price44966⟩
  · unfold CheckedAddress
    rw [target104109]
    exact ⟨move104109, price44978⟩
  · unfold CheckedAddress
    rw [target104110]
    exact ⟨move104110, price45004⟩
  · unfold CheckedAddress
    rw [target104111]
    exact ⟨move104111, price45006⟩

end Levine.RankThreeLowCharts.Chart1018
