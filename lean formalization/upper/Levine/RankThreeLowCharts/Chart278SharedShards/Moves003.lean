import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56791 : moveTest 56791 = true := by kernel_check_true
private theorem target56791 : target (flat 56791) = 18826 := of_decide_eq_true (by kernel_check_true)

private theorem move56792 : moveTest 56792 = true := by kernel_check_true
private theorem target56792 : target (flat 56792) = 18829 := of_decide_eq_true (by kernel_check_true)

private theorem move56793 : moveTest 56793 = true := by kernel_check_true
private theorem target56793 : target (flat 56793) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56794 : moveTest 56794 = true := by kernel_check_true
private theorem target56794 : target (flat 56794) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56795 : moveTest 56795 = true := by kernel_check_true
private theorem target56795 : target (flat 56795) = 18845 := of_decide_eq_true (by kernel_check_true)

private theorem move56796 : moveTest 56796 = true := by kernel_check_true
private theorem target56796 : target (flat 56796) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56797 : moveTest 56797 = true := by kernel_check_true
private theorem target56797 : target (flat 56797) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56798 : moveTest 56798 = true := by kernel_check_true
private theorem target56798 : target (flat 56798) = 18824 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 56791 ≤ a) (hi : a < 56799) :
    CheckedAddress a := by
  have choice : a = 56791 ∨ a = 56792 ∨ a = 56793 ∨ a = 56794 ∨ a = 56795 ∨ a = 56796 ∨ a = 56797 ∨ a = 56798 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56791]
    exact ⟨move56791, price18826⟩
  · unfold CheckedAddress
    rw [target56792]
    exact ⟨move56792, price18829⟩
  · unfold CheckedAddress
    rw [target56793]
    exact ⟨move56793, price18848⟩
  · unfold CheckedAddress
    rw [target56794]
    exact ⟨move56794, price18844⟩
  · unfold CheckedAddress
    rw [target56795]
    exact ⟨move56795, price18845⟩
  · unfold CheckedAddress
    rw [target56796]
    exact ⟨move56796, price18830⟩
  · unfold CheckedAddress
    rw [target56797]
    exact ⟨move56797, price18841⟩
  · unfold CheckedAddress
    rw [target56798]
    exact ⟨move56798, price18824⟩

end Levine.RankThreeLowCharts.Chart278
