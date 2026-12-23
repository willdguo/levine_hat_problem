import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115333 : moveTest 115333 = true := by kernel_check_true
private theorem target115333 : target (flat 115333) = 50260 := of_decide_eq_true (by kernel_check_true)

private theorem move115334 : moveTest 115334 = true := by kernel_check_true
private theorem target115334 : target (flat 115334) = 50261 := of_decide_eq_true (by kernel_check_true)

private theorem move115335 : moveTest 115335 = true := by kernel_check_true
private theorem target115335 : target (flat 115335) = 50260 := of_decide_eq_true (by kernel_check_true)

private theorem move115336 : moveTest 115336 = true := by kernel_check_true
private theorem target115336 : target (flat 115336) = 50279 := of_decide_eq_true (by kernel_check_true)

private theorem move115337 : moveTest 115337 = true := by kernel_check_true
private theorem target115337 : target (flat 115337) = 50260 := of_decide_eq_true (by kernel_check_true)

private theorem move115338 : moveTest 115338 = true := by kernel_check_true
private theorem target115338 : target (flat 115338) = 50261 := of_decide_eq_true (by kernel_check_true)

private theorem move115339 : moveTest 115339 = true := by kernel_check_true
private theorem target115339 : target (flat 115339) = 50260 := of_decide_eq_true (by kernel_check_true)

private theorem move115340 : moveTest 115340 = true := by kernel_check_true
private theorem target115340 : target (flat 115340) = 50261 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 115333 ≤ a) (hi : a < 115341) :
    CheckedAddress a := by
  have choice : a = 115333 ∨ a = 115334 ∨ a = 115335 ∨ a = 115336 ∨ a = 115337 ∨ a = 115338 ∨ a = 115339 ∨ a = 115340 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115333]
    exact ⟨move115333, price50260⟩
  · unfold CheckedAddress
    rw [target115334]
    exact ⟨move115334, price50261⟩
  · unfold CheckedAddress
    rw [target115335]
    exact ⟨move115335, price50260⟩
  · unfold CheckedAddress
    rw [target115336]
    exact ⟨move115336, price50279⟩
  · unfold CheckedAddress
    rw [target115337]
    exact ⟨move115337, price50260⟩
  · unfold CheckedAddress
    rw [target115338]
    exact ⟨move115338, price50261⟩
  · unfold CheckedAddress
    rw [target115339]
    exact ⟨move115339, price50260⟩
  · unfold CheckedAddress
    rw [target115340]
    exact ⟨move115340, price50261⟩

end Levine.RankThreeLowCharts.Chart1479
