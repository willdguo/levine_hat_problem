import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80480 : moveTest 80480 = true := by kernel_check_true
private theorem target80480 : target (flat 80480) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80481 : moveTest 80481 = true := by kernel_check_true
private theorem target80481 : target (flat 80481) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80482 : moveTest 80482 = true := by kernel_check_true
private theorem target80482 : target (flat 80482) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80483 : moveTest 80483 = true := by kernel_check_true
private theorem target80483 : target (flat 80483) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80484 : moveTest 80484 = true := by kernel_check_true
private theorem target80484 : target (flat 80484) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80485 : moveTest 80485 = true := by kernel_check_true
private theorem target80485 : target (flat 80485) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80486 : moveTest 80486 = true := by kernel_check_true
private theorem target80486 : target (flat 80486) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80487 : moveTest 80487 = true := by kernel_check_true
private theorem target80487 : target (flat 80487) = 30820 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 80480 ≤ a) (hi : a < 80488) :
    CheckedAddress a := by
  have choice : a = 80480 ∨ a = 80481 ∨ a = 80482 ∨ a = 80483 ∨ a = 80484 ∨ a = 80485 ∨ a = 80486 ∨ a = 80487 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80480]
    exact ⟨move80480, price30820⟩
  · unfold CheckedAddress
    rw [target80481]
    exact ⟨move80481, price30820⟩
  · unfold CheckedAddress
    rw [target80482]
    exact ⟨move80482, price30824⟩
  · unfold CheckedAddress
    rw [target80483]
    exact ⟨move80483, price30830⟩
  · unfold CheckedAddress
    rw [target80484]
    exact ⟨move80484, price30830⟩
  · unfold CheckedAddress
    rw [target80485]
    exact ⟨move80485, price30824⟩
  · unfold CheckedAddress
    rw [target80486]
    exact ⟨move80486, price30820⟩
  · unfold CheckedAddress
    rw [target80487]
    exact ⟨move80487, price30820⟩

end Levine.RankThreeLowCharts.Chart513
