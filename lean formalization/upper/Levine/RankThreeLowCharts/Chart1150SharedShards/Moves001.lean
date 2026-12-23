import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109902 : moveTest 109902 = true := by kernel_check_true
private theorem target109902 : target (flat 109902) = 46360 := of_decide_eq_true (by kernel_check_true)

private theorem move109903 : moveTest 109903 = true := by kernel_check_true
private theorem target109903 : target (flat 109903) = 46346 := of_decide_eq_true (by kernel_check_true)

private theorem move109904 : moveTest 109904 = true := by kernel_check_true
private theorem target109904 : target (flat 109904) = 46382 := of_decide_eq_true (by kernel_check_true)

private theorem move109905 : moveTest 109905 = true := by kernel_check_true
private theorem target109905 : target (flat 109905) = 46374 := of_decide_eq_true (by kernel_check_true)

private theorem move109906 : moveTest 109906 = true := by kernel_check_true
private theorem target109906 : target (flat 109906) = 46371 := of_decide_eq_true (by kernel_check_true)

private theorem move109907 : moveTest 109907 = true := by kernel_check_true
private theorem target109907 : target (flat 109907) = 46365 := of_decide_eq_true (by kernel_check_true)

private theorem move109908 : moveTest 109908 = true := by kernel_check_true
private theorem target109908 : target (flat 109908) = 46362 := of_decide_eq_true (by kernel_check_true)

private theorem move109909 : moveTest 109909 = true := by kernel_check_true
private theorem target109909 : target (flat 109909) = 46355 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 109902 ≤ a) (hi : a < 109910) :
    CheckedAddress a := by
  have choice : a = 109902 ∨ a = 109903 ∨ a = 109904 ∨ a = 109905 ∨ a = 109906 ∨ a = 109907 ∨ a = 109908 ∨ a = 109909 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109902]
    exact ⟨move109902, price46360⟩
  · unfold CheckedAddress
    rw [target109903]
    exact ⟨move109903, price46346⟩
  · unfold CheckedAddress
    rw [target109904]
    exact ⟨move109904, price46382⟩
  · unfold CheckedAddress
    rw [target109905]
    exact ⟨move109905, price46374⟩
  · unfold CheckedAddress
    rw [target109906]
    exact ⟨move109906, price46371⟩
  · unfold CheckedAddress
    rw [target109907]
    exact ⟨move109907, price46365⟩
  · unfold CheckedAddress
    rw [target109908]
    exact ⟨move109908, price46362⟩
  · unfold CheckedAddress
    rw [target109909]
    exact ⟨move109909, price46355⟩

end Levine.RankThreeLowCharts.Chart1150
