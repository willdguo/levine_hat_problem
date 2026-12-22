import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115871 : moveTest 115871 = true := by kernel_check_true
private theorem target115871 : target (flat 115871) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115872 : moveTest 115872 = true := by kernel_check_true
private theorem target115872 : target (flat 115872) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115873 : moveTest 115873 = true := by kernel_check_true
private theorem target115873 : target (flat 115873) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115874 : moveTest 115874 = true := by kernel_check_true
private theorem target115874 : target (flat 115874) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115875 : moveTest 115875 = true := by kernel_check_true
private theorem target115875 : target (flat 115875) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115876 : moveTest 115876 = true := by kernel_check_true
private theorem target115876 : target (flat 115876) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115877 : moveTest 115877 = true := by kernel_check_true
private theorem target115877 : target (flat 115877) = 50484 := of_decide_eq_true (by kernel_check_true)

private theorem move115878 : moveTest 115878 = true := by kernel_check_true
private theorem target115878 : target (flat 115878) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 115871 ≤ a) (hi : a < 115879) :
    CheckedAddress a := by
  have choice : a = 115871 ∨ a = 115872 ∨ a = 115873 ∨ a = 115874 ∨ a = 115875 ∨ a = 115876 ∨ a = 115877 ∨ a = 115878 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115871]
    exact ⟨move115871, price50484⟩
  · unfold CheckedAddress
    rw [target115872]
    exact ⟨move115872, price50484⟩
  · unfold CheckedAddress
    rw [target115873]
    exact ⟨move115873, price50484⟩
  · unfold CheckedAddress
    rw [target115874]
    exact ⟨move115874, price50484⟩
  · unfold CheckedAddress
    rw [target115875]
    exact ⟨move115875, price50484⟩
  · unfold CheckedAddress
    rw [target115876]
    exact ⟨move115876, price50484⟩
  · unfold CheckedAddress
    rw [target115877]
    exact ⟨move115877, price50484⟩
  · unfold CheckedAddress
    rw [target115878]
    exact ⟨move115878, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
