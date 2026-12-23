import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30863 : moveTest 30863 = true := by kernel_check_true
private theorem target30863 : target (flat 30863) = 9334 := of_decide_eq_true (by kernel_check_true)

private theorem move30864 : moveTest 30864 = true := by kernel_check_true
private theorem target30864 : target (flat 30864) = 9305 := of_decide_eq_true (by kernel_check_true)

private theorem move30865 : moveTest 30865 = true := by kernel_check_true
private theorem target30865 : target (flat 30865) = 9303 := of_decide_eq_true (by kernel_check_true)

private theorem move30866 : moveTest 30866 = true := by kernel_check_true
private theorem target30866 : target (flat 30866) = 9302 := of_decide_eq_true (by kernel_check_true)

private theorem move30867 : moveTest 30867 = true := by kernel_check_true
private theorem target30867 : target (flat 30867) = 9312 := of_decide_eq_true (by kernel_check_true)

private theorem move30868 : moveTest 30868 = true := by kernel_check_true
private theorem target30868 : target (flat 30868) = 9326 := of_decide_eq_true (by kernel_check_true)

private theorem move30869 : moveTest 30869 = true := by kernel_check_true
private theorem target30869 : target (flat 30869) = 9311 := of_decide_eq_true (by kernel_check_true)

private theorem move30870 : moveTest 30870 = true := by kernel_check_true
private theorem target30870 : target (flat 30870) = 9322 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 30863 ≤ a) (hi : a < 30871) :
    CheckedAddress a := by
  have choice : a = 30863 ∨ a = 30864 ∨ a = 30865 ∨ a = 30866 ∨ a = 30867 ∨ a = 30868 ∨ a = 30869 ∨ a = 30870 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30863]
    exact ⟨move30863, price9334⟩
  · unfold CheckedAddress
    rw [target30864]
    exact ⟨move30864, price9305⟩
  · unfold CheckedAddress
    rw [target30865]
    exact ⟨move30865, price9303⟩
  · unfold CheckedAddress
    rw [target30866]
    exact ⟨move30866, price9302⟩
  · unfold CheckedAddress
    rw [target30867]
    exact ⟨move30867, price9312⟩
  · unfold CheckedAddress
    rw [target30868]
    exact ⟨move30868, price9326⟩
  · unfold CheckedAddress
    rw [target30869]
    exact ⟨move30869, price9311⟩
  · unfold CheckedAddress
    rw [target30870]
    exact ⟨move30870, price9322⟩

end Levine.RankThreeLowCharts.Chart85
