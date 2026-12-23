import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39623 : moveTest 39623 = true := by kernel_check_true
private theorem target39623 : target (flat 39623) = 12474 := of_decide_eq_true (by kernel_check_true)

private theorem move39624 : moveTest 39624 = true := by kernel_check_true
private theorem target39624 : target (flat 39624) = 12483 := of_decide_eq_true (by kernel_check_true)

private theorem move39625 : moveTest 39625 = true := by kernel_check_true
private theorem target39625 : target (flat 39625) = 12483 := of_decide_eq_true (by kernel_check_true)

private theorem move39626 : moveTest 39626 = true := by kernel_check_true
private theorem target39626 : target (flat 39626) = 12498 := of_decide_eq_true (by kernel_check_true)

private theorem move39627 : moveTest 39627 = true := by kernel_check_true
private theorem target39627 : target (flat 39627) = 12498 := of_decide_eq_true (by kernel_check_true)

private theorem move39628 : moveTest 39628 = true := by kernel_check_true
private theorem target39628 : target (flat 39628) = 12510 := of_decide_eq_true (by kernel_check_true)

private theorem move39629 : moveTest 39629 = true := by kernel_check_true
private theorem target39629 : target (flat 39629) = 12492 := of_decide_eq_true (by kernel_check_true)

private theorem move39630 : moveTest 39630 = true := by kernel_check_true
private theorem target39630 : target (flat 39630) = 12507 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 39623 ≤ a) (hi : a < 39631) :
    CheckedAddress a := by
  have choice : a = 39623 ∨ a = 39624 ∨ a = 39625 ∨ a = 39626 ∨ a = 39627 ∨ a = 39628 ∨ a = 39629 ∨ a = 39630 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39623]
    exact ⟨move39623, price12474⟩
  · unfold CheckedAddress
    rw [target39624]
    exact ⟨move39624, price12483⟩
  · unfold CheckedAddress
    rw [target39625]
    exact ⟨move39625, price12483⟩
  · unfold CheckedAddress
    rw [target39626]
    exact ⟨move39626, price12498⟩
  · unfold CheckedAddress
    rw [target39627]
    exact ⟨move39627, price12498⟩
  · unfold CheckedAddress
    rw [target39628]
    exact ⟨move39628, price12510⟩
  · unfold CheckedAddress
    rw [target39629]
    exact ⟨move39629, price12492⟩
  · unfold CheckedAddress
    rw [target39630]
    exact ⟨move39630, price12507⟩

end Levine.RankThreeLowCharts.Chart155
