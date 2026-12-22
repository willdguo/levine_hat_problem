import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110344 : moveTest 110344 = true := by kernel_check_true
private theorem target110344 : target (flat 110344) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110345 : moveTest 110345 = true := by kernel_check_true
private theorem target110345 : target (flat 110345) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110346 : moveTest 110346 = true := by kernel_check_true
private theorem target110346 : target (flat 110346) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110347 : moveTest 110347 = true := by kernel_check_true
private theorem target110347 : target (flat 110347) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110348 : moveTest 110348 = true := by kernel_check_true
private theorem target110348 : target (flat 110348) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110349 : moveTest 110349 = true := by kernel_check_true
private theorem target110349 : target (flat 110349) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110350 : moveTest 110350 = true := by kernel_check_true
private theorem target110350 : target (flat 110350) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110351 : moveTest 110351 = true := by kernel_check_true
private theorem target110351 : target (flat 110351) = 46710 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 110344 ≤ a) (hi : a < 110352) :
    CheckedAddress a := by
  have choice : a = 110344 ∨ a = 110345 ∨ a = 110346 ∨ a = 110347 ∨ a = 110348 ∨ a = 110349 ∨ a = 110350 ∨ a = 110351 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110344]
    exact ⟨move110344, price46713⟩
  · unfold CheckedAddress
    rw [target110345]
    exact ⟨move110345, price46713⟩
  · unfold CheckedAddress
    rw [target110346]
    exact ⟨move110346, price46713⟩
  · unfold CheckedAddress
    rw [target110347]
    exact ⟨move110347, price46713⟩
  · unfold CheckedAddress
    rw [target110348]
    exact ⟨move110348, price46709⟩
  · unfold CheckedAddress
    rw [target110349]
    exact ⟨move110349, price46709⟩
  · unfold CheckedAddress
    rw [target110350]
    exact ⟨move110350, price46710⟩
  · unfold CheckedAddress
    rw [target110351]
    exact ⟨move110351, price46710⟩

end Levine.RankThreeLowCharts.Chart1183
