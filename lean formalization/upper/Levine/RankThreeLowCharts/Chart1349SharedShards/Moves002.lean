import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113866 : moveTest 113866 = true := by kernel_check_true
private theorem target113866 : target (flat 113866) = 49512 := of_decide_eq_true (by kernel_check_true)

private theorem move113867 : moveTest 113867 = true := by kernel_check_true
private theorem target113867 : target (flat 113867) = 49518 := of_decide_eq_true (by kernel_check_true)

private theorem move113868 : moveTest 113868 = true := by kernel_check_true
private theorem target113868 : target (flat 113868) = 49527 := of_decide_eq_true (by kernel_check_true)

private theorem move113869 : moveTest 113869 = true := by kernel_check_true
private theorem target113869 : target (flat 113869) = 49529 := of_decide_eq_true (by kernel_check_true)

private theorem move113870 : moveTest 113870 = true := by kernel_check_true
private theorem target113870 : target (flat 113870) = 49528 := of_decide_eq_true (by kernel_check_true)

private theorem move113871 : moveTest 113871 = true := by kernel_check_true
private theorem target113871 : target (flat 113871) = 49532 := of_decide_eq_true (by kernel_check_true)

private theorem move113872 : moveTest 113872 = true := by kernel_check_true
private theorem target113872 : target (flat 113872) = 49525 := of_decide_eq_true (by kernel_check_true)

private theorem move113873 : moveTest 113873 = true := by kernel_check_true
private theorem target113873 : target (flat 113873) = 49531 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 113866 ≤ a) (hi : a < 113874) :
    CheckedAddress a := by
  have choice : a = 113866 ∨ a = 113867 ∨ a = 113868 ∨ a = 113869 ∨ a = 113870 ∨ a = 113871 ∨ a = 113872 ∨ a = 113873 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113866]
    exact ⟨move113866, price49512⟩
  · unfold CheckedAddress
    rw [target113867]
    exact ⟨move113867, price49518⟩
  · unfold CheckedAddress
    rw [target113868]
    exact ⟨move113868, price49527⟩
  · unfold CheckedAddress
    rw [target113869]
    exact ⟨move113869, price49529⟩
  · unfold CheckedAddress
    rw [target113870]
    exact ⟨move113870, price49528⟩
  · unfold CheckedAddress
    rw [target113871]
    exact ⟨move113871, price49532⟩
  · unfold CheckedAddress
    rw [target113872]
    exact ⟨move113872, price49525⟩
  · unfold CheckedAddress
    rw [target113873]
    exact ⟨move113873, price49531⟩

end Levine.RankThreeLowCharts.Chart1349
