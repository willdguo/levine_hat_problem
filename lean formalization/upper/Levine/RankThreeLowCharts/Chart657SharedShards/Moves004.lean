import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89625 : moveTest 89625 = true := by kernel_check_true
private theorem target89625 : target (flat 89625) = 36669 := of_decide_eq_true (by kernel_check_true)

private theorem move89626 : moveTest 89626 = true := by kernel_check_true
private theorem target89626 : target (flat 89626) = 36677 := of_decide_eq_true (by kernel_check_true)

private theorem move89627 : moveTest 89627 = true := by kernel_check_true
private theorem target89627 : target (flat 89627) = 36673 := of_decide_eq_true (by kernel_check_true)

private theorem move89628 : moveTest 89628 = true := by kernel_check_true
private theorem target89628 : target (flat 89628) = 36670 := of_decide_eq_true (by kernel_check_true)

private theorem move89629 : moveTest 89629 = true := by kernel_check_true
private theorem target89629 : target (flat 89629) = 36680 := of_decide_eq_true (by kernel_check_true)

private theorem move89630 : moveTest 89630 = true := by kernel_check_true
private theorem target89630 : target (flat 89630) = 36678 := of_decide_eq_true (by kernel_check_true)

private theorem move89631 : moveTest 89631 = true := by kernel_check_true
private theorem target89631 : target (flat 89631) = 36665 := of_decide_eq_true (by kernel_check_true)

private theorem move89632 : moveTest 89632 = true := by kernel_check_true
private theorem target89632 : target (flat 89632) = 36671 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 89625 ≤ a) (hi : a < 89633) :
    CheckedAddress a := by
  have choice : a = 89625 ∨ a = 89626 ∨ a = 89627 ∨ a = 89628 ∨ a = 89629 ∨ a = 89630 ∨ a = 89631 ∨ a = 89632 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89625]
    exact ⟨move89625, price36669⟩
  · unfold CheckedAddress
    rw [target89626]
    exact ⟨move89626, price36677⟩
  · unfold CheckedAddress
    rw [target89627]
    exact ⟨move89627, price36673⟩
  · unfold CheckedAddress
    rw [target89628]
    exact ⟨move89628, price36670⟩
  · unfold CheckedAddress
    rw [target89629]
    exact ⟨move89629, price36680⟩
  · unfold CheckedAddress
    rw [target89630]
    exact ⟨move89630, price36678⟩
  · unfold CheckedAddress
    rw [target89631]
    exact ⟨move89631, price36665⟩
  · unfold CheckedAddress
    rw [target89632]
    exact ⟨move89632, price36671⟩

end Levine.RankThreeLowCharts.Chart657
