import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45497 : moveTest 45497 = true := by kernel_check_true
private theorem target45497 : target (flat 45497) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45498 : moveTest 45498 = true := by kernel_check_true
private theorem target45498 : target (flat 45498) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45499 : moveTest 45499 = true := by kernel_check_true
private theorem target45499 : target (flat 45499) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45500 : moveTest 45500 = true := by kernel_check_true
private theorem target45500 : target (flat 45500) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45501 : moveTest 45501 = true := by kernel_check_true
private theorem target45501 : target (flat 45501) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45502 : moveTest 45502 = true := by kernel_check_true
private theorem target45502 : target (flat 45502) = 16636 := of_decide_eq_true (by kernel_check_true)

private theorem move45503 : moveTest 45503 = true := by kernel_check_true
private theorem target45503 : target (flat 45503) = 16626 := of_decide_eq_true (by kernel_check_true)

private theorem move45504 : moveTest 45504 = true := by kernel_check_true
private theorem target45504 : target (flat 45504) = 16626 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 45497 ≤ a) (hi : a < 45505) :
    CheckedAddress a := by
  have choice : a = 45497 ∨ a = 45498 ∨ a = 45499 ∨ a = 45500 ∨ a = 45501 ∨ a = 45502 ∨ a = 45503 ∨ a = 45504 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45497]
    exact ⟨move45497, price16624⟩
  · unfold CheckedAddress
    rw [target45498]
    exact ⟨move45498, price16641⟩
  · unfold CheckedAddress
    rw [target45499]
    exact ⟨move45499, price16641⟩
  · unfold CheckedAddress
    rw [target45500]
    exact ⟨move45500, price16642⟩
  · unfold CheckedAddress
    rw [target45501]
    exact ⟨move45501, price16642⟩
  · unfold CheckedAddress
    rw [target45502]
    exact ⟨move45502, price16636⟩
  · unfold CheckedAddress
    rw [target45503]
    exact ⟨move45503, price16626⟩
  · unfold CheckedAddress
    rw [target45504]
    exact ⟨move45504, price16626⟩

end Levine.RankThreeLowCharts.Chart219
