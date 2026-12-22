import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115863 : moveTest 115863 = true := by kernel_check_true
private theorem target115863 : target (flat 115863) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115864 : moveTest 115864 = true := by kernel_check_true
private theorem target115864 : target (flat 115864) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115865 : moveTest 115865 = true := by kernel_check_true
private theorem target115865 : target (flat 115865) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115866 : moveTest 115866 = true := by kernel_check_true
private theorem target115866 : target (flat 115866) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115867 : moveTest 115867 = true := by kernel_check_true
private theorem target115867 : target (flat 115867) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115868 : moveTest 115868 = true := by kernel_check_true
private theorem target115868 : target (flat 115868) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115869 : moveTest 115869 = true := by kernel_check_true
private theorem target115869 : target (flat 115869) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115870 : moveTest 115870 = true := by kernel_check_true
private theorem target115870 : target (flat 115870) = 50484 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 115863 ≤ a) (hi : a < 115871) :
    CheckedAddress a := by
  have choice : a = 115863 ∨ a = 115864 ∨ a = 115865 ∨ a = 115866 ∨ a = 115867 ∨ a = 115868 ∨ a = 115869 ∨ a = 115870 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115863]
    exact ⟨move115863, price50484⟩
  · unfold CheckedAddress
    rw [target115864]
    exact ⟨move115864, price50484⟩
  · unfold CheckedAddress
    rw [target115865]
    exact ⟨move115865, price50484⟩
  · unfold CheckedAddress
    rw [target115866]
    exact ⟨move115866, price50484⟩
  · unfold CheckedAddress
    rw [target115867]
    exact ⟨move115867, price50484⟩
  · unfold CheckedAddress
    rw [target115868]
    exact ⟨move115868, price50484⟩
  · unfold CheckedAddress
    rw [target115869]
    exact ⟨move115869, price50484⟩
  · unfold CheckedAddress
    rw [target115870]
    exact ⟨move115870, price50484⟩

end Levine.RankThreeLowCharts.Chart1520
