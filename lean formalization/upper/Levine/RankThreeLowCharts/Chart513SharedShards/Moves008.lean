import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80544 : moveTest 80544 = true := by kernel_check_true
private theorem target80544 : target (flat 80544) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80545 : moveTest 80545 = true := by kernel_check_true
private theorem target80545 : target (flat 80545) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80546 : moveTest 80546 = true := by kernel_check_true
private theorem target80546 : target (flat 80546) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80547 : moveTest 80547 = true := by kernel_check_true
private theorem target80547 : target (flat 80547) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80548 : moveTest 80548 = true := by kernel_check_true
private theorem target80548 : target (flat 80548) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80549 : moveTest 80549 = true := by kernel_check_true
private theorem target80549 : target (flat 80549) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80550 : moveTest 80550 = true := by kernel_check_true
private theorem target80550 : target (flat 80550) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80551 : moveTest 80551 = true := by kernel_check_true
private theorem target80551 : target (flat 80551) = 30821 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 80544 ≤ a) (hi : a < 80552) :
    CheckedAddress a := by
  have choice : a = 80544 ∨ a = 80545 ∨ a = 80546 ∨ a = 80547 ∨ a = 80548 ∨ a = 80549 ∨ a = 80550 ∨ a = 80551 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80544]
    exact ⟨move80544, price30830⟩
  · unfold CheckedAddress
    rw [target80545]
    exact ⟨move80545, price30827⟩
  · unfold CheckedAddress
    rw [target80546]
    exact ⟨move80546, price30824⟩
  · unfold CheckedAddress
    rw [target80547]
    exact ⟨move80547, price30822⟩
  · unfold CheckedAddress
    rw [target80548]
    exact ⟨move80548, price30827⟩
  · unfold CheckedAddress
    rw [target80549]
    exact ⟨move80549, price30828⟩
  · unfold CheckedAddress
    rw [target80550]
    exact ⟨move80550, price30829⟩
  · unfold CheckedAddress
    rw [target80551]
    exact ⟨move80551, price30821⟩

end Levine.RankThreeLowCharts.Chart513
