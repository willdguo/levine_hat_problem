import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115341 : moveTest 115341 = true := by kernel_check_true
private theorem target115341 : target (flat 115341) = 50259 := of_decide_eq_true (by kernel_check_true)

private theorem move115342 : moveTest 115342 = true := by kernel_check_true
private theorem target115342 : target (flat 115342) = 50259 := of_decide_eq_true (by kernel_check_true)

private theorem move115343 : moveTest 115343 = true := by kernel_check_true
private theorem target115343 : target (flat 115343) = 50279 := of_decide_eq_true (by kernel_check_true)

private theorem move115344 : moveTest 115344 = true := by kernel_check_true
private theorem target115344 : target (flat 115344) = 50279 := of_decide_eq_true (by kernel_check_true)

private theorem move115345 : moveTest 115345 = true := by kernel_check_true
private theorem target115345 : target (flat 115345) = 50267 := of_decide_eq_true (by kernel_check_true)

private theorem move115346 : moveTest 115346 = true := by kernel_check_true
private theorem target115346 : target (flat 115346) = 50268 := of_decide_eq_true (by kernel_check_true)

private theorem move115347 : moveTest 115347 = true := by kernel_check_true
private theorem target115347 : target (flat 115347) = 50277 := of_decide_eq_true (by kernel_check_true)

private theorem move115348 : moveTest 115348 = true := by kernel_check_true
private theorem target115348 : target (flat 115348) = 50268 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 115341 ≤ a) (hi : a < 115349) :
    CheckedAddress a := by
  have choice : a = 115341 ∨ a = 115342 ∨ a = 115343 ∨ a = 115344 ∨ a = 115345 ∨ a = 115346 ∨ a = 115347 ∨ a = 115348 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115341]
    exact ⟨move115341, price50259⟩
  · unfold CheckedAddress
    rw [target115342]
    exact ⟨move115342, price50259⟩
  · unfold CheckedAddress
    rw [target115343]
    exact ⟨move115343, price50279⟩
  · unfold CheckedAddress
    rw [target115344]
    exact ⟨move115344, price50279⟩
  · unfold CheckedAddress
    rw [target115345]
    exact ⟨move115345, price50267⟩
  · unfold CheckedAddress
    rw [target115346]
    exact ⟨move115346, price50268⟩
  · unfold CheckedAddress
    rw [target115347]
    exact ⟨move115347, price50277⟩
  · unfold CheckedAddress
    rw [target115348]
    exact ⟨move115348, price50268⟩

end Levine.RankThreeLowCharts.Chart1479
