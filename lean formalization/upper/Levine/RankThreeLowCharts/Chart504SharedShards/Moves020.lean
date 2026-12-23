import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79840 : moveTest 79840 = true := by kernel_check_true
private theorem target79840 : target (flat 79840) = 30619 := of_decide_eq_true (by kernel_check_true)

private theorem move79841 : moveTest 79841 = true := by kernel_check_true
private theorem target79841 : target (flat 79841) = 30619 := of_decide_eq_true (by kernel_check_true)

private theorem move79842 : moveTest 79842 = true := by kernel_check_true
private theorem target79842 : target (flat 79842) = 30631 := of_decide_eq_true (by kernel_check_true)

private theorem move79843 : moveTest 79843 = true := by kernel_check_true
private theorem target79843 : target (flat 79843) = 30627 := of_decide_eq_true (by kernel_check_true)

private theorem move79844 : moveTest 79844 = true := by kernel_check_true
private theorem target79844 : target (flat 79844) = 30631 := of_decide_eq_true (by kernel_check_true)

private theorem move79845 : moveTest 79845 = true := by kernel_check_true
private theorem target79845 : target (flat 79845) = 30627 := of_decide_eq_true (by kernel_check_true)

private theorem move79846 : moveTest 79846 = true := by kernel_check_true
private theorem target79846 : target (flat 79846) = 30623 := of_decide_eq_true (by kernel_check_true)

private theorem move79847 : moveTest 79847 = true := by kernel_check_true
private theorem target79847 : target (flat 79847) = 30623 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 79840 ≤ a) (hi : a < 79848) :
    CheckedAddress a := by
  have choice : a = 79840 ∨ a = 79841 ∨ a = 79842 ∨ a = 79843 ∨ a = 79844 ∨ a = 79845 ∨ a = 79846 ∨ a = 79847 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79840]
    exact ⟨move79840, price30619⟩
  · unfold CheckedAddress
    rw [target79841]
    exact ⟨move79841, price30619⟩
  · unfold CheckedAddress
    rw [target79842]
    exact ⟨move79842, price30631⟩
  · unfold CheckedAddress
    rw [target79843]
    exact ⟨move79843, price30627⟩
  · unfold CheckedAddress
    rw [target79844]
    exact ⟨move79844, price30631⟩
  · unfold CheckedAddress
    rw [target79845]
    exact ⟨move79845, price30627⟩
  · unfold CheckedAddress
    rw [target79846]
    exact ⟨move79846, price30623⟩
  · unfold CheckedAddress
    rw [target79847]
    exact ⟨move79847, price30623⟩

end Levine.RankThreeLowCharts.Chart504
