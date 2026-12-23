import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110540 : moveTest 110540 = true := by kernel_check_true
private theorem target110540 : target (flat 110540) = 46760 := of_decide_eq_true (by kernel_check_true)

private theorem move110541 : moveTest 110541 = true := by kernel_check_true
private theorem target110541 : target (flat 110541) = 46735 := of_decide_eq_true (by kernel_check_true)

private theorem move110542 : moveTest 110542 = true := by kernel_check_true
private theorem target110542 : target (flat 110542) = 46752 := of_decide_eq_true (by kernel_check_true)

private theorem move110543 : moveTest 110543 = true := by kernel_check_true
private theorem target110543 : target (flat 110543) = 46749 := of_decide_eq_true (by kernel_check_true)

private theorem move110544 : moveTest 110544 = true := by kernel_check_true
private theorem target110544 : target (flat 110544) = 46763 := of_decide_eq_true (by kernel_check_true)

private theorem move110545 : moveTest 110545 = true := by kernel_check_true
private theorem target110545 : target (flat 110545) = 46762 := of_decide_eq_true (by kernel_check_true)

private theorem move110546 : moveTest 110546 = true := by kernel_check_true
private theorem target110546 : target (flat 110546) = 46753 := of_decide_eq_true (by kernel_check_true)

private theorem move110547 : moveTest 110547 = true := by kernel_check_true
private theorem target110547 : target (flat 110547) = 46744 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 110540 ≤ a) (hi : a < 110548) :
    CheckedAddress a := by
  have choice : a = 110540 ∨ a = 110541 ∨ a = 110542 ∨ a = 110543 ∨ a = 110544 ∨ a = 110545 ∨ a = 110546 ∨ a = 110547 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110540]
    exact ⟨move110540, price46760⟩
  · unfold CheckedAddress
    rw [target110541]
    exact ⟨move110541, price46735⟩
  · unfold CheckedAddress
    rw [target110542]
    exact ⟨move110542, price46752⟩
  · unfold CheckedAddress
    rw [target110543]
    exact ⟨move110543, price46749⟩
  · unfold CheckedAddress
    rw [target110544]
    exact ⟨move110544, price46763⟩
  · unfold CheckedAddress
    rw [target110545]
    exact ⟨move110545, price46762⟩
  · unfold CheckedAddress
    rw [target110546]
    exact ⟨move110546, price46753⟩
  · unfold CheckedAddress
    rw [target110547]
    exact ⟨move110547, price46744⟩

end Levine.RankThreeLowCharts.Chart1194
