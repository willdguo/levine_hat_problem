import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79704 : moveTest 79704 = true := by kernel_check_true
private theorem target79704 : target (flat 79704) = 30597 := of_decide_eq_true (by kernel_check_true)

private theorem move79705 : moveTest 79705 = true := by kernel_check_true
private theorem target79705 : target (flat 79705) = 30633 := of_decide_eq_true (by kernel_check_true)

private theorem move79706 : moveTest 79706 = true := by kernel_check_true
private theorem target79706 : target (flat 79706) = 30629 := of_decide_eq_true (by kernel_check_true)

private theorem move79707 : moveTest 79707 = true := by kernel_check_true
private theorem target79707 : target (flat 79707) = 30597 := of_decide_eq_true (by kernel_check_true)

private theorem move79708 : moveTest 79708 = true := by kernel_check_true
private theorem target79708 : target (flat 79708) = 30633 := of_decide_eq_true (by kernel_check_true)

private theorem move79709 : moveTest 79709 = true := by kernel_check_true
private theorem target79709 : target (flat 79709) = 30629 := of_decide_eq_true (by kernel_check_true)

private theorem move79710 : moveTest 79710 = true := by kernel_check_true
private theorem target79710 : target (flat 79710) = 30603 := of_decide_eq_true (by kernel_check_true)

private theorem move79711 : moveTest 79711 = true := by kernel_check_true
private theorem target79711 : target (flat 79711) = 30614 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 79704 ≤ a) (hi : a < 79712) :
    CheckedAddress a := by
  have choice : a = 79704 ∨ a = 79705 ∨ a = 79706 ∨ a = 79707 ∨ a = 79708 ∨ a = 79709 ∨ a = 79710 ∨ a = 79711 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79704]
    exact ⟨move79704, price30597⟩
  · unfold CheckedAddress
    rw [target79705]
    exact ⟨move79705, price30633⟩
  · unfold CheckedAddress
    rw [target79706]
    exact ⟨move79706, price30629⟩
  · unfold CheckedAddress
    rw [target79707]
    exact ⟨move79707, price30597⟩
  · unfold CheckedAddress
    rw [target79708]
    exact ⟨move79708, price30633⟩
  · unfold CheckedAddress
    rw [target79709]
    exact ⟨move79709, price30629⟩
  · unfold CheckedAddress
    rw [target79710]
    exact ⟨move79710, price30603⟩
  · unfold CheckedAddress
    rw [target79711]
    exact ⟨move79711, price30614⟩

end Levine.RankThreeLowCharts.Chart504
