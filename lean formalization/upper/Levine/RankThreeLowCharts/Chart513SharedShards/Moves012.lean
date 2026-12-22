import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80576 : moveTest 80576 = true := by kernel_check_true
private theorem target80576 : target (flat 80576) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80577 : moveTest 80577 = true := by kernel_check_true
private theorem target80577 : target (flat 80577) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80578 : moveTest 80578 = true := by kernel_check_true
private theorem target80578 : target (flat 80578) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80579 : moveTest 80579 = true := by kernel_check_true
private theorem target80579 : target (flat 80579) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80580 : moveTest 80580 = true := by kernel_check_true
private theorem target80580 : target (flat 80580) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80581 : moveTest 80581 = true := by kernel_check_true
private theorem target80581 : target (flat 80581) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80582 : moveTest 80582 = true := by kernel_check_true
private theorem target80582 : target (flat 80582) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80583 : moveTest 80583 = true := by kernel_check_true
private theorem target80583 : target (flat 80583) = 30827 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 80576 ≤ a) (hi : a < 80584) :
    CheckedAddress a := by
  have choice : a = 80576 ∨ a = 80577 ∨ a = 80578 ∨ a = 80579 ∨ a = 80580 ∨ a = 80581 ∨ a = 80582 ∨ a = 80583 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80576]
    exact ⟨move80576, price30829⟩
  · unfold CheckedAddress
    rw [target80577]
    exact ⟨move80577, price30825⟩
  · unfold CheckedAddress
    rw [target80578]
    exact ⟨move80578, price30828⟩
  · unfold CheckedAddress
    rw [target80579]
    exact ⟨move80579, price30820⟩
  · unfold CheckedAddress
    rw [target80580]
    exact ⟨move80580, price30824⟩
  · unfold CheckedAddress
    rw [target80581]
    exact ⟨move80581, price30830⟩
  · unfold CheckedAddress
    rw [target80582]
    exact ⟨move80582, price30822⟩
  · unfold CheckedAddress
    rw [target80583]
    exact ⟨move80583, price30827⟩

end Levine.RankThreeLowCharts.Chart513
