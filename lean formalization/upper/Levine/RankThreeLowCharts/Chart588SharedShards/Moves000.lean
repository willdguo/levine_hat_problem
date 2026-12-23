import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86033 : moveTest 86033 = true := by kernel_check_true
private theorem target86033 : target (flat 86033) = 34717 := of_decide_eq_true (by kernel_check_true)

private theorem move86034 : moveTest 86034 = true := by kernel_check_true
private theorem target86034 : target (flat 86034) = 34716 := of_decide_eq_true (by kernel_check_true)

private theorem move86035 : moveTest 86035 = true := by kernel_check_true
private theorem target86035 : target (flat 86035) = 34702 := of_decide_eq_true (by kernel_check_true)

private theorem move86036 : moveTest 86036 = true := by kernel_check_true
private theorem target86036 : target (flat 86036) = 34701 := of_decide_eq_true (by kernel_check_true)

private theorem move86037 : moveTest 86037 = true := by kernel_check_true
private theorem target86037 : target (flat 86037) = 34700 := of_decide_eq_true (by kernel_check_true)

private theorem move86038 : moveTest 86038 = true := by kernel_check_true
private theorem target86038 : target (flat 86038) = 34715 := of_decide_eq_true (by kernel_check_true)

private theorem move86039 : moveTest 86039 = true := by kernel_check_true
private theorem target86039 : target (flat 86039) = 34708 := of_decide_eq_true (by kernel_check_true)

private theorem move86040 : moveTest 86040 = true := by kernel_check_true
private theorem target86040 : target (flat 86040) = 34713 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 86033 ≤ a) (hi : a < 86041) :
    CheckedAddress a := by
  have choice : a = 86033 ∨ a = 86034 ∨ a = 86035 ∨ a = 86036 ∨ a = 86037 ∨ a = 86038 ∨ a = 86039 ∨ a = 86040 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86033]
    exact ⟨move86033, price34717⟩
  · unfold CheckedAddress
    rw [target86034]
    exact ⟨move86034, price34716⟩
  · unfold CheckedAddress
    rw [target86035]
    exact ⟨move86035, price34702⟩
  · unfold CheckedAddress
    rw [target86036]
    exact ⟨move86036, price34701⟩
  · unfold CheckedAddress
    rw [target86037]
    exact ⟨move86037, price34700⟩
  · unfold CheckedAddress
    rw [target86038]
    exact ⟨move86038, price34715⟩
  · unfold CheckedAddress
    rw [target86039]
    exact ⟨move86039, price34708⟩
  · unfold CheckedAddress
    rw [target86040]
    exact ⟨move86040, price34713⟩

end Levine.RankThreeLowCharts.Chart588
