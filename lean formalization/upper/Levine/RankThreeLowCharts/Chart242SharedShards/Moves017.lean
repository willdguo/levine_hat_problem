import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49821 : moveTest 49821 = true := by kernel_check_true
private theorem target49821 : target (flat 49821) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49822 : moveTest 49822 = true := by kernel_check_true
private theorem target49822 : target (flat 49822) = 17082 := of_decide_eq_true (by kernel_check_true)

private theorem move49823 : moveTest 49823 = true := by kernel_check_true
private theorem target49823 : target (flat 49823) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49824 : moveTest 49824 = true := by kernel_check_true
private theorem target49824 : target (flat 49824) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49825 : moveTest 49825 = true := by kernel_check_true
private theorem target49825 : target (flat 49825) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49826 : moveTest 49826 = true := by kernel_check_true
private theorem target49826 : target (flat 49826) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49827 : moveTest 49827 = true := by kernel_check_true
private theorem target49827 : target (flat 49827) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49828 : moveTest 49828 = true := by kernel_check_true
private theorem target49828 : target (flat 49828) = 17082 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 49821 ≤ a) (hi : a < 49829) :
    CheckedAddress a := by
  have choice : a = 49821 ∨ a = 49822 ∨ a = 49823 ∨ a = 49824 ∨ a = 49825 ∨ a = 49826 ∨ a = 49827 ∨ a = 49828 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49821]
    exact ⟨move49821, price17085⟩
  · unfold CheckedAddress
    rw [target49822]
    exact ⟨move49822, price17082⟩
  · unfold CheckedAddress
    rw [target49823]
    exact ⟨move49823, price17090⟩
  · unfold CheckedAddress
    rw [target49824]
    exact ⟨move49824, price17080⟩
  · unfold CheckedAddress
    rw [target49825]
    exact ⟨move49825, price17089⟩
  · unfold CheckedAddress
    rw [target49826]
    exact ⟨move49826, price17086⟩
  · unfold CheckedAddress
    rw [target49827]
    exact ⟨move49827, price17085⟩
  · unfold CheckedAddress
    rw [target49828]
    exact ⟨move49828, price17082⟩

end Levine.RankThreeLowCharts.Chart242
