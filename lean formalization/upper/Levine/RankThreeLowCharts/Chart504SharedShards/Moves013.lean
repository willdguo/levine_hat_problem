import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79784 : moveTest 79784 = true := by kernel_check_true
private theorem target79784 : target (flat 79784) = 30601 := of_decide_eq_true (by kernel_check_true)

private theorem move79785 : moveTest 79785 = true := by kernel_check_true
private theorem target79785 : target (flat 79785) = 30610 := of_decide_eq_true (by kernel_check_true)

private theorem move79786 : moveTest 79786 = true := by kernel_check_true
private theorem target79786 : target (flat 79786) = 30637 := of_decide_eq_true (by kernel_check_true)

private theorem move79787 : moveTest 79787 = true := by kernel_check_true
private theorem target79787 : target (flat 79787) = 30622 := of_decide_eq_true (by kernel_check_true)

private theorem move79788 : moveTest 79788 = true := by kernel_check_true
private theorem target79788 : target (flat 79788) = 30601 := of_decide_eq_true (by kernel_check_true)

private theorem move79789 : moveTest 79789 = true := by kernel_check_true
private theorem target79789 : target (flat 79789) = 30610 := of_decide_eq_true (by kernel_check_true)

private theorem move79790 : moveTest 79790 = true := by kernel_check_true
private theorem target79790 : target (flat 79790) = 30637 := of_decide_eq_true (by kernel_check_true)

private theorem move79791 : moveTest 79791 = true := by kernel_check_true
private theorem target79791 : target (flat 79791) = 30622 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 79784 ≤ a) (hi : a < 79792) :
    CheckedAddress a := by
  have choice : a = 79784 ∨ a = 79785 ∨ a = 79786 ∨ a = 79787 ∨ a = 79788 ∨ a = 79789 ∨ a = 79790 ∨ a = 79791 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79784]
    exact ⟨move79784, price30601⟩
  · unfold CheckedAddress
    rw [target79785]
    exact ⟨move79785, price30610⟩
  · unfold CheckedAddress
    rw [target79786]
    exact ⟨move79786, price30637⟩
  · unfold CheckedAddress
    rw [target79787]
    exact ⟨move79787, price30622⟩
  · unfold CheckedAddress
    rw [target79788]
    exact ⟨move79788, price30601⟩
  · unfold CheckedAddress
    rw [target79789]
    exact ⟨move79789, price30610⟩
  · unfold CheckedAddress
    rw [target79790]
    exact ⟨move79790, price30637⟩
  · unfold CheckedAddress
    rw [target79791]
    exact ⟨move79791, price30622⟩

end Levine.RankThreeLowCharts.Chart504
