import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101320 : moveTest 101320 = true := by kernel_check_true
private theorem target101320 : target (flat 101320) = 43639 := of_decide_eq_true (by kernel_check_true)

private theorem move101321 : moveTest 101321 = true := by kernel_check_true
private theorem target101321 : target (flat 101321) = 43623 := of_decide_eq_true (by kernel_check_true)

private theorem move101322 : moveTest 101322 = true := by kernel_check_true
private theorem target101322 : target (flat 101322) = 43655 := of_decide_eq_true (by kernel_check_true)

private theorem move101323 : moveTest 101323 = true := by kernel_check_true
private theorem target101323 : target (flat 101323) = 43638 := of_decide_eq_true (by kernel_check_true)

private theorem move101324 : moveTest 101324 = true := by kernel_check_true
private theorem target101324 : target (flat 101324) = 43636 := of_decide_eq_true (by kernel_check_true)

private theorem move101325 : moveTest 101325 = true := by kernel_check_true
private theorem target101325 : target (flat 101325) = 43625 := of_decide_eq_true (by kernel_check_true)

private theorem move101326 : moveTest 101326 = true := by kernel_check_true
private theorem target101326 : target (flat 101326) = 43657 := of_decide_eq_true (by kernel_check_true)

private theorem move101327 : moveTest 101327 = true := by kernel_check_true
private theorem target101327 : target (flat 101327) = 43641 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 101320 ≤ a) (hi : a < 101328) :
    CheckedAddress a := by
  have choice : a = 101320 ∨ a = 101321 ∨ a = 101322 ∨ a = 101323 ∨ a = 101324 ∨ a = 101325 ∨ a = 101326 ∨ a = 101327 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101320]
    exact ⟨move101320, price43639⟩
  · unfold CheckedAddress
    rw [target101321]
    exact ⟨move101321, price43623⟩
  · unfold CheckedAddress
    rw [target101322]
    exact ⟨move101322, price43655⟩
  · unfold CheckedAddress
    rw [target101323]
    exact ⟨move101323, price43638⟩
  · unfold CheckedAddress
    rw [target101324]
    exact ⟨move101324, price43636⟩
  · unfold CheckedAddress
    rw [target101325]
    exact ⟨move101325, price43625⟩
  · unfold CheckedAddress
    rw [target101326]
    exact ⟨move101326, price43657⟩
  · unfold CheckedAddress
    rw [target101327]
    exact ⟨move101327, price43641⟩

end Levine.RankThreeLowCharts.Chart904
