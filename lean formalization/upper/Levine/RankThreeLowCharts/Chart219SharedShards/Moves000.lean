import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45393 : moveTest 45393 = true := by kernel_check_true
private theorem target45393 : target (flat 45393) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45394 : moveTest 45394 = true := by kernel_check_true
private theorem target45394 : target (flat 45394) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45395 : moveTest 45395 = true := by kernel_check_true
private theorem target45395 : target (flat 45395) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45396 : moveTest 45396 = true := by kernel_check_true
private theorem target45396 : target (flat 45396) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45397 : moveTest 45397 = true := by kernel_check_true
private theorem target45397 : target (flat 45397) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45398 : moveTest 45398 = true := by kernel_check_true
private theorem target45398 : target (flat 45398) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45399 : moveTest 45399 = true := by kernel_check_true
private theorem target45399 : target (flat 45399) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45400 : moveTest 45400 = true := by kernel_check_true
private theorem target45400 : target (flat 45400) = 16644 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 45393 ≤ a) (hi : a < 45401) :
    CheckedAddress a := by
  have choice : a = 45393 ∨ a = 45394 ∨ a = 45395 ∨ a = 45396 ∨ a = 45397 ∨ a = 45398 ∨ a = 45399 ∨ a = 45400 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45393]
    exact ⟨move45393, price16636⟩
  · unfold CheckedAddress
    rw [target45394]
    exact ⟨move45394, price16636⟩
  · unfold CheckedAddress
    rw [target45395]
    exact ⟨move45395, price16626⟩
  · unfold CheckedAddress
    rw [target45396]
    exact ⟨move45396, price16626⟩
  · unfold CheckedAddress
    rw [target45397]
    exact ⟨move45397, price16644⟩
  · unfold CheckedAddress
    rw [target45398]
    exact ⟨move45398, price16644⟩
  · unfold CheckedAddress
    rw [target45399]
    exact ⟨move45399, price16644⟩
  · unfold CheckedAddress
    rw [target45400]
    exact ⟨move45400, price16644⟩

end Levine.RankThreeLowCharts.Chart219
