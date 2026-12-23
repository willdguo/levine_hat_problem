import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68667 : moveTest 68667 = true := by kernel_check_true
private theorem target68667 : target (flat 68667) = 24123 := of_decide_eq_true (by kernel_check_true)

private theorem move68668 : moveTest 68668 = true := by kernel_check_true
private theorem target68668 : target (flat 68668) = 24142 := of_decide_eq_true (by kernel_check_true)

private theorem move68669 : moveTest 68669 = true := by kernel_check_true
private theorem target68669 : target (flat 68669) = 24122 := of_decide_eq_true (by kernel_check_true)

private theorem move68670 : moveTest 68670 = true := by kernel_check_true
private theorem target68670 : target (flat 68670) = 24136 := of_decide_eq_true (by kernel_check_true)

private theorem move68671 : moveTest 68671 = true := by kernel_check_true
private theorem target68671 : target (flat 68671) = 24137 := of_decide_eq_true (by kernel_check_true)

private theorem move68672 : moveTest 68672 = true := by kernel_check_true
private theorem target68672 : target (flat 68672) = 24165 := of_decide_eq_true (by kernel_check_true)

private theorem move68673 : moveTest 68673 = true := by kernel_check_true
private theorem target68673 : target (flat 68673) = 24175 := of_decide_eq_true (by kernel_check_true)

private theorem move68674 : moveTest 68674 = true := by kernel_check_true
private theorem target68674 : target (flat 68674) = 24139 := of_decide_eq_true (by kernel_check_true)

private theorem move68675 : moveTest 68675 = true := by kernel_check_true
private theorem target68675 : target (flat 68675) = 24113 := of_decide_eq_true (by kernel_check_true)

private theorem move68676 : moveTest 68676 = true := by kernel_check_true
private theorem target68676 : target (flat 68676) = 24145 := of_decide_eq_true (by kernel_check_true)

private theorem move68677 : moveTest 68677 = true := by kernel_check_true
private theorem target68677 : target (flat 68677) = 24140 := of_decide_eq_true (by kernel_check_true)

private theorem move68678 : moveTest 68678 = true := by kernel_check_true
private theorem target68678 : target (flat 68678) = 24163 := of_decide_eq_true (by kernel_check_true)

private theorem move68679 : moveTest 68679 = true := by kernel_check_true
private theorem target68679 : target (flat 68679) = 24173 := of_decide_eq_true (by kernel_check_true)

private theorem move68680 : moveTest 68680 = true := by kernel_check_true
private theorem target68680 : target (flat 68680) = 24138 := of_decide_eq_true (by kernel_check_true)

private theorem move68681 : moveTest 68681 = true := by kernel_check_true
private theorem target68681 : target (flat 68681) = 24129 := of_decide_eq_true (by kernel_check_true)

private theorem move68682 : moveTest 68682 = true := by kernel_check_true
private theorem target68682 : target (flat 68682) = 24141 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 68667 ≤ a) (hi : a < 68683) :
    CheckedAddress a := by
  have choice : a = 68667 ∨ a = 68668 ∨ a = 68669 ∨ a = 68670 ∨ a = 68671 ∨ a = 68672 ∨ a = 68673 ∨ a = 68674 ∨ a = 68675 ∨ a = 68676 ∨ a = 68677 ∨ a = 68678 ∨ a = 68679 ∨ a = 68680 ∨ a = 68681 ∨ a = 68682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68667]
    exact ⟨move68667, price24123⟩
  · unfold CheckedAddress
    rw [target68668]
    exact ⟨move68668, price24142⟩
  · unfold CheckedAddress
    rw [target68669]
    exact ⟨move68669, price24122⟩
  · unfold CheckedAddress
    rw [target68670]
    exact ⟨move68670, price24136⟩
  · unfold CheckedAddress
    rw [target68671]
    exact ⟨move68671, price24137⟩
  · unfold CheckedAddress
    rw [target68672]
    exact ⟨move68672, price24165⟩
  · unfold CheckedAddress
    rw [target68673]
    exact ⟨move68673, price24175⟩
  · unfold CheckedAddress
    rw [target68674]
    exact ⟨move68674, price24139⟩
  · unfold CheckedAddress
    rw [target68675]
    exact ⟨move68675, price24113⟩
  · unfold CheckedAddress
    rw [target68676]
    exact ⟨move68676, price24145⟩
  · unfold CheckedAddress
    rw [target68677]
    exact ⟨move68677, price24140⟩
  · unfold CheckedAddress
    rw [target68678]
    exact ⟨move68678, price24163⟩
  · unfold CheckedAddress
    rw [target68679]
    exact ⟨move68679, price24173⟩
  · unfold CheckedAddress
    rw [target68680]
    exact ⟨move68680, price24138⟩
  · unfold CheckedAddress
    rw [target68681]
    exact ⟨move68681, price24129⟩
  · unfold CheckedAddress
    rw [target68682]
    exact ⟨move68682, price24141⟩

end Levine.RankThreeLowCharts.Chart429
