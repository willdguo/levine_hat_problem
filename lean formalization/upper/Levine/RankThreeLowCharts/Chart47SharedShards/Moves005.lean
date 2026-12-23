import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20096 : moveTest 20096 = true := by kernel_check_true
private theorem target20096 : target (flat 20096) = 3889 := of_decide_eq_true (by kernel_check_true)

private theorem move20097 : moveTest 20097 = true := by kernel_check_true
private theorem target20097 : target (flat 20097) = 3923 := of_decide_eq_true (by kernel_check_true)

private theorem move20098 : moveTest 20098 = true := by kernel_check_true
private theorem target20098 : target (flat 20098) = 3889 := of_decide_eq_true (by kernel_check_true)

private theorem move20099 : moveTest 20099 = true := by kernel_check_true
private theorem target20099 : target (flat 20099) = 3923 := of_decide_eq_true (by kernel_check_true)

private theorem move20100 : moveTest 20100 = true := by kernel_check_true
private theorem target20100 : target (flat 20100) = 3875 := of_decide_eq_true (by kernel_check_true)

private theorem move20101 : moveTest 20101 = true := by kernel_check_true
private theorem target20101 : target (flat 20101) = 3912 := of_decide_eq_true (by kernel_check_true)

private theorem move20102 : moveTest 20102 = true := by kernel_check_true
private theorem target20102 : target (flat 20102) = 3863 := of_decide_eq_true (by kernel_check_true)

private theorem move20103 : moveTest 20103 = true := by kernel_check_true
private theorem target20103 : target (flat 20103) = 3902 := of_decide_eq_true (by kernel_check_true)

private theorem move20104 : moveTest 20104 = true := by kernel_check_true
private theorem target20104 : target (flat 20104) = 3863 := of_decide_eq_true (by kernel_check_true)

private theorem move20105 : moveTest 20105 = true := by kernel_check_true
private theorem target20105 : target (flat 20105) = 3902 := of_decide_eq_true (by kernel_check_true)

private theorem move20106 : moveTest 20106 = true := by kernel_check_true
private theorem target20106 : target (flat 20106) = 3875 := of_decide_eq_true (by kernel_check_true)

private theorem move20107 : moveTest 20107 = true := by kernel_check_true
private theorem target20107 : target (flat 20107) = 3912 := of_decide_eq_true (by kernel_check_true)

private theorem move20108 : moveTest 20108 = true := by kernel_check_true
private theorem target20108 : target (flat 20108) = 3886 := of_decide_eq_true (by kernel_check_true)

private theorem move20109 : moveTest 20109 = true := by kernel_check_true
private theorem target20109 : target (flat 20109) = 3886 := of_decide_eq_true (by kernel_check_true)

private theorem move20110 : moveTest 20110 = true := by kernel_check_true
private theorem target20110 : target (flat 20110) = 3884 := of_decide_eq_true (by kernel_check_true)

private theorem move20111 : moveTest 20111 = true := by kernel_check_true
private theorem target20111 : target (flat 20111) = 3920 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 20096 ≤ a) (hi : a < 20112) :
    CheckedAddress a := by
  have choice : a = 20096 ∨ a = 20097 ∨ a = 20098 ∨ a = 20099 ∨ a = 20100 ∨ a = 20101 ∨ a = 20102 ∨ a = 20103 ∨ a = 20104 ∨ a = 20105 ∨ a = 20106 ∨ a = 20107 ∨ a = 20108 ∨ a = 20109 ∨ a = 20110 ∨ a = 20111 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20096]
    exact ⟨move20096, price3889⟩
  · unfold CheckedAddress
    rw [target20097]
    exact ⟨move20097, price3923⟩
  · unfold CheckedAddress
    rw [target20098]
    exact ⟨move20098, price3889⟩
  · unfold CheckedAddress
    rw [target20099]
    exact ⟨move20099, price3923⟩
  · unfold CheckedAddress
    rw [target20100]
    exact ⟨move20100, price3875⟩
  · unfold CheckedAddress
    rw [target20101]
    exact ⟨move20101, price3912⟩
  · unfold CheckedAddress
    rw [target20102]
    exact ⟨move20102, price3863⟩
  · unfold CheckedAddress
    rw [target20103]
    exact ⟨move20103, price3902⟩
  · unfold CheckedAddress
    rw [target20104]
    exact ⟨move20104, price3863⟩
  · unfold CheckedAddress
    rw [target20105]
    exact ⟨move20105, price3902⟩
  · unfold CheckedAddress
    rw [target20106]
    exact ⟨move20106, price3875⟩
  · unfold CheckedAddress
    rw [target20107]
    exact ⟨move20107, price3912⟩
  · unfold CheckedAddress
    rw [target20108]
    exact ⟨move20108, price3886⟩
  · unfold CheckedAddress
    rw [target20109]
    exact ⟨move20109, price3886⟩
  · unfold CheckedAddress
    rw [target20110]
    exact ⟨move20110, price3884⟩
  · unfold CheckedAddress
    rw [target20111]
    exact ⟨move20111, price3920⟩

end Levine.RankThreeLowCharts.Chart47
