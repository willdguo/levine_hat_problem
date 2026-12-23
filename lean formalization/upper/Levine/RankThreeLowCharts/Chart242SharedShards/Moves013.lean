import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49789 : moveTest 49789 = true := by kernel_check_true
private theorem target49789 : target (flat 49789) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49790 : moveTest 49790 = true := by kernel_check_true
private theorem target49790 : target (flat 49790) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49791 : moveTest 49791 = true := by kernel_check_true
private theorem target49791 : target (flat 49791) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49792 : moveTest 49792 = true := by kernel_check_true
private theorem target49792 : target (flat 49792) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49793 : moveTest 49793 = true := by kernel_check_true
private theorem target49793 : target (flat 49793) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49794 : moveTest 49794 = true := by kernel_check_true
private theorem target49794 : target (flat 49794) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49795 : moveTest 49795 = true := by kernel_check_true
private theorem target49795 : target (flat 49795) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49796 : moveTest 49796 = true := by kernel_check_true
private theorem target49796 : target (flat 49796) = 17095 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 49789 ≤ a) (hi : a < 49797) :
    CheckedAddress a := by
  have choice : a = 49789 ∨ a = 49790 ∨ a = 49791 ∨ a = 49792 ∨ a = 49793 ∨ a = 49794 ∨ a = 49795 ∨ a = 49796 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49789]
    exact ⟨move49789, price17090⟩
  · unfold CheckedAddress
    rw [target49790]
    exact ⟨move49790, price17095⟩
  · unfold CheckedAddress
    rw [target49791]
    exact ⟨move49791, price17086⟩
  · unfold CheckedAddress
    rw [target49792]
    exact ⟨move49792, price17086⟩
  · unfold CheckedAddress
    rw [target49793]
    exact ⟨move49793, price17097⟩
  · unfold CheckedAddress
    rw [target49794]
    exact ⟨move49794, price17089⟩
  · unfold CheckedAddress
    rw [target49795]
    exact ⟨move49795, price17090⟩
  · unfold CheckedAddress
    rw [target49796]
    exact ⟨move49796, price17095⟩

end Levine.RankThreeLowCharts.Chart242
