import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109037 : moveTest 109037 = true := by kernel_check_true
private theorem target109037 : target (flat 109037) = 45834 := of_decide_eq_true (by kernel_check_true)

private theorem move109038 : moveTest 109038 = true := by kernel_check_true
private theorem target109038 : target (flat 109038) = 45829 := of_decide_eq_true (by kernel_check_true)

private theorem move109039 : moveTest 109039 = true := by kernel_check_true
private theorem target109039 : target (flat 109039) = 45828 := of_decide_eq_true (by kernel_check_true)

private theorem move109040 : moveTest 109040 = true := by kernel_check_true
private theorem target109040 : target (flat 109040) = 45821 := of_decide_eq_true (by kernel_check_true)

private theorem move109041 : moveTest 109041 = true := by kernel_check_true
private theorem target109041 : target (flat 109041) = 45822 := of_decide_eq_true (by kernel_check_true)

private theorem move109042 : moveTest 109042 = true := by kernel_check_true
private theorem target109042 : target (flat 109042) = 45817 := of_decide_eq_true (by kernel_check_true)

private theorem move109043 : moveTest 109043 = true := by kernel_check_true
private theorem target109043 : target (flat 109043) = 45820 := of_decide_eq_true (by kernel_check_true)

private theorem move109044 : moveTest 109044 = true := by kernel_check_true
private theorem target109044 : target (flat 109044) = 45792 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 109037 ≤ a) (hi : a < 109045) :
    CheckedAddress a := by
  have choice : a = 109037 ∨ a = 109038 ∨ a = 109039 ∨ a = 109040 ∨ a = 109041 ∨ a = 109042 ∨ a = 109043 ∨ a = 109044 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109037]
    exact ⟨move109037, price45834⟩
  · unfold CheckedAddress
    rw [target109038]
    exact ⟨move109038, price45829⟩
  · unfold CheckedAddress
    rw [target109039]
    exact ⟨move109039, price45828⟩
  · unfold CheckedAddress
    rw [target109040]
    exact ⟨move109040, price45821⟩
  · unfold CheckedAddress
    rw [target109041]
    exact ⟨move109041, price45822⟩
  · unfold CheckedAddress
    rw [target109042]
    exact ⟨move109042, price45817⟩
  · unfold CheckedAddress
    rw [target109043]
    exact ⟨move109043, price45820⟩
  · unfold CheckedAddress
    rw [target109044]
    exact ⟨move109044, price45792⟩

end Levine.RankThreeLowCharts.Chart1092
