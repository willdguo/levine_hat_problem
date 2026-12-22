import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80528 : moveTest 80528 = true := by kernel_check_true
private theorem target80528 : target (flat 80528) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80529 : moveTest 80529 = true := by kernel_check_true
private theorem target80529 : target (flat 80529) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80530 : moveTest 80530 = true := by kernel_check_true
private theorem target80530 : target (flat 80530) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80531 : moveTest 80531 = true := by kernel_check_true
private theorem target80531 : target (flat 80531) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80532 : moveTest 80532 = true := by kernel_check_true
private theorem target80532 : target (flat 80532) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80533 : moveTest 80533 = true := by kernel_check_true
private theorem target80533 : target (flat 80533) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80534 : moveTest 80534 = true := by kernel_check_true
private theorem target80534 : target (flat 80534) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80535 : moveTest 80535 = true := by kernel_check_true
private theorem target80535 : target (flat 80535) = 30831 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 80528 ≤ a) (hi : a < 80536) :
    CheckedAddress a := by
  have choice : a = 80528 ∨ a = 80529 ∨ a = 80530 ∨ a = 80531 ∨ a = 80532 ∨ a = 80533 ∨ a = 80534 ∨ a = 80535 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80528]
    exact ⟨move80528, price30833⟩
  · unfold CheckedAddress
    rw [target80529]
    exact ⟨move80529, price30827⟩
  · unfold CheckedAddress
    rw [target80530]
    exact ⟨move80530, price30825⟩
  · unfold CheckedAddress
    rw [target80531]
    exact ⟨move80531, price30828⟩
  · unfold CheckedAddress
    rw [target80532]
    exact ⟨move80532, price30821⟩
  · unfold CheckedAddress
    rw [target80533]
    exact ⟨move80533, price30831⟩
  · unfold CheckedAddress
    rw [target80534]
    exact ⟨move80534, price30821⟩
  · unfold CheckedAddress
    rw [target80535]
    exact ⟨move80535, price30831⟩

end Levine.RankThreeLowCharts.Chart513
