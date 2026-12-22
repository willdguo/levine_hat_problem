import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109111 : moveTest 109111 = true := by kernel_check_true
private theorem target109111 : target (flat 109111) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109112 : moveTest 109112 = true := by kernel_check_true
private theorem target109112 : target (flat 109112) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109113 : moveTest 109113 = true := by kernel_check_true
private theorem target109113 : target (flat 109113) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109114 : moveTest 109114 = true := by kernel_check_true
private theorem target109114 : target (flat 109114) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109115 : moveTest 109115 = true := by kernel_check_true
private theorem target109115 : target (flat 109115) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109116 : moveTest 109116 = true := by kernel_check_true
private theorem target109116 : target (flat 109116) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109117 : moveTest 109117 = true := by kernel_check_true
private theorem target109117 : target (flat 109117) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109118 : moveTest 109118 = true := by kernel_check_true
private theorem target109118 : target (flat 109118) = 45839 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 109111 ≤ a) (hi : a < 109119) :
    CheckedAddress a := by
  have choice : a = 109111 ∨ a = 109112 ∨ a = 109113 ∨ a = 109114 ∨ a = 109115 ∨ a = 109116 ∨ a = 109117 ∨ a = 109118 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109111]
    exact ⟨move109111, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109112]
    exact ⟨move109112, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109113]
    exact ⟨move109113, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109114]
    exact ⟨move109114, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109115]
    exact ⟨move109115, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109116]
    exact ⟨move109116, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109117]
    exact ⟨move109117, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109118]
    exact ⟨move109118, price45839, caps45839⟩

end Levine.RankThreeLowCharts.Chart1093
