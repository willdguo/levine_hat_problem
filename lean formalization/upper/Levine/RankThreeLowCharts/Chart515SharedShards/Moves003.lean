import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80842 : moveTest 80842 = true := by kernel_check_true
private theorem target80842 : target (flat 80842) = 30927 := of_decide_eq_true (by kernel_check_true)

private theorem move80843 : moveTest 80843 = true := by kernel_check_true
private theorem target80843 : target (flat 80843) = 30904 := of_decide_eq_true (by kernel_check_true)

private theorem move80844 : moveTest 80844 = true := by kernel_check_true
private theorem target80844 : target (flat 80844) = 30904 := of_decide_eq_true (by kernel_check_true)

private theorem move80845 : moveTest 80845 = true := by kernel_check_true
private theorem target80845 : target (flat 80845) = 30900 := of_decide_eq_true (by kernel_check_true)

private theorem move80846 : moveTest 80846 = true := by kernel_check_true
private theorem target80846 : target (flat 80846) = 30896 := of_decide_eq_true (by kernel_check_true)

private theorem move80847 : moveTest 80847 = true := by kernel_check_true
private theorem target80847 : target (flat 80847) = 30914 := of_decide_eq_true (by kernel_check_true)

private theorem move80848 : moveTest 80848 = true := by kernel_check_true
private theorem target80848 : target (flat 80848) = 30930 := of_decide_eq_true (by kernel_check_true)

private theorem move80849 : moveTest 80849 = true := by kernel_check_true
private theorem target80849 : target (flat 80849) = 30930 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 80842 ≤ a) (hi : a < 80850) :
    CheckedAddress a := by
  have choice : a = 80842 ∨ a = 80843 ∨ a = 80844 ∨ a = 80845 ∨ a = 80846 ∨ a = 80847 ∨ a = 80848 ∨ a = 80849 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80842]
    exact ⟨move80842, price30927⟩
  · unfold CheckedAddress
    rw [target80843]
    exact ⟨move80843, price30904⟩
  · unfold CheckedAddress
    rw [target80844]
    exact ⟨move80844, price30904⟩
  · unfold CheckedAddress
    rw [target80845]
    exact ⟨move80845, price30900⟩
  · unfold CheckedAddress
    rw [target80846]
    exact ⟨move80846, price30896⟩
  · unfold CheckedAddress
    rw [target80847]
    exact ⟨move80847, price30914⟩
  · unfold CheckedAddress
    rw [target80848]
    exact ⟨move80848, price30930⟩
  · unfold CheckedAddress
    rw [target80849]
    exact ⟨move80849, price30930⟩

end Levine.RankThreeLowCharts.Chart515
