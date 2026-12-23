import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57857 : moveTest 57857 = true := by kernel_check_true
private theorem target57857 : target (flat 57857) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57858 : moveTest 57858 = true := by kernel_check_true
private theorem target57858 : target (flat 57858) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57859 : moveTest 57859 = true := by kernel_check_true
private theorem target57859 : target (flat 57859) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57860 : moveTest 57860 = true := by kernel_check_true
private theorem target57860 : target (flat 57860) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57861 : moveTest 57861 = true := by kernel_check_true
private theorem target57861 : target (flat 57861) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57862 : moveTest 57862 = true := by kernel_check_true
private theorem target57862 : target (flat 57862) = 19084 := of_decide_eq_true (by kernel_check_true)

private theorem move57863 : moveTest 57863 = true := by kernel_check_true
private theorem target57863 : target (flat 57863) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57864 : moveTest 57864 = true := by kernel_check_true
private theorem target57864 : target (flat 57864) = 19086 := of_decide_eq_true (by kernel_check_true)

private theorem move57865 : moveTest 57865 = true := by kernel_check_true
private theorem target57865 : target (flat 57865) = 19058 := of_decide_eq_true (by kernel_check_true)

private theorem move57866 : moveTest 57866 = true := by kernel_check_true
private theorem target57866 : target (flat 57866) = 19058 := of_decide_eq_true (by kernel_check_true)

private theorem move57867 : moveTest 57867 = true := by kernel_check_true
private theorem target57867 : target (flat 57867) = 19065 := of_decide_eq_true (by kernel_check_true)

private theorem move57868 : moveTest 57868 = true := by kernel_check_true
private theorem target57868 : target (flat 57868) = 19050 := of_decide_eq_true (by kernel_check_true)

private theorem move57869 : moveTest 57869 = true := by kernel_check_true
private theorem target57869 : target (flat 57869) = 19065 := of_decide_eq_true (by kernel_check_true)

private theorem move57870 : moveTest 57870 = true := by kernel_check_true
private theorem target57870 : target (flat 57870) = 19050 := of_decide_eq_true (by kernel_check_true)

private theorem move57871 : moveTest 57871 = true := by kernel_check_true
private theorem target57871 : target (flat 57871) = 19082 := of_decide_eq_true (by kernel_check_true)

private theorem move57872 : moveTest 57872 = true := by kernel_check_true
private theorem target57872 : target (flat 57872) = 19082 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 57857 ≤ a) (hi : a < 57873) :
    CheckedAddress a := by
  have choice : a = 57857 ∨ a = 57858 ∨ a = 57859 ∨ a = 57860 ∨ a = 57861 ∨ a = 57862 ∨ a = 57863 ∨ a = 57864 ∨ a = 57865 ∨ a = 57866 ∨ a = 57867 ∨ a = 57868 ∨ a = 57869 ∨ a = 57870 ∨ a = 57871 ∨ a = 57872 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57857]
    exact ⟨move57857, price19086⟩
  · unfold CheckedAddress
    rw [target57858]
    exact ⟨move57858, price19086⟩
  · unfold CheckedAddress
    rw [target57859]
    exact ⟨move57859, price19084⟩
  · unfold CheckedAddress
    rw [target57860]
    exact ⟨move57860, price19084⟩
  · unfold CheckedAddress
    rw [target57861]
    exact ⟨move57861, price19084⟩
  · unfold CheckedAddress
    rw [target57862]
    exact ⟨move57862, price19084⟩
  · unfold CheckedAddress
    rw [target57863]
    exact ⟨move57863, price19086⟩
  · unfold CheckedAddress
    rw [target57864]
    exact ⟨move57864, price19086⟩
  · unfold CheckedAddress
    rw [target57865]
    exact ⟨move57865, price19058⟩
  · unfold CheckedAddress
    rw [target57866]
    exact ⟨move57866, price19058⟩
  · unfold CheckedAddress
    rw [target57867]
    exact ⟨move57867, price19065⟩
  · unfold CheckedAddress
    rw [target57868]
    exact ⟨move57868, price19050⟩
  · unfold CheckedAddress
    rw [target57869]
    exact ⟨move57869, price19065⟩
  · unfold CheckedAddress
    rw [target57870]
    exact ⟨move57870, price19050⟩
  · unfold CheckedAddress
    rw [target57871]
    exact ⟨move57871, price19082⟩
  · unfold CheckedAddress
    rw [target57872]
    exact ⟨move57872, price19082⟩

end Levine.RankThreeLowCharts.Chart286
