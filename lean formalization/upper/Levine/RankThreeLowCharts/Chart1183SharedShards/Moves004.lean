import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110336 : moveTest 110336 = true := by kernel_check_true
private theorem target110336 : target (flat 110336) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110337 : moveTest 110337 = true := by kernel_check_true
private theorem target110337 : target (flat 110337) = 46712 := of_decide_eq_true (by kernel_check_true)

private theorem move110338 : moveTest 110338 = true := by kernel_check_true
private theorem target110338 : target (flat 110338) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110339 : moveTest 110339 = true := by kernel_check_true
private theorem target110339 : target (flat 110339) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110340 : moveTest 110340 = true := by kernel_check_true
private theorem target110340 : target (flat 110340) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110341 : moveTest 110341 = true := by kernel_check_true
private theorem target110341 : target (flat 110341) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110342 : moveTest 110342 = true := by kernel_check_true
private theorem target110342 : target (flat 110342) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110343 : moveTest 110343 = true := by kernel_check_true
private theorem target110343 : target (flat 110343) = 46713 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 110336 ≤ a) (hi : a < 110344) :
    CheckedAddress a := by
  have choice : a = 110336 ∨ a = 110337 ∨ a = 110338 ∨ a = 110339 ∨ a = 110340 ∨ a = 110341 ∨ a = 110342 ∨ a = 110343 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110336]
    exact ⟨move110336, price46715⟩
  · unfold CheckedAddress
    rw [target110337]
    exact ⟨move110337, price46712⟩
  · unfold CheckedAddress
    rw [target110338]
    exact ⟨move110338, price46713⟩
  · unfold CheckedAddress
    rw [target110339]
    exact ⟨move110339, price46713⟩
  · unfold CheckedAddress
    rw [target110340]
    exact ⟨move110340, price46713⟩
  · unfold CheckedAddress
    rw [target110341]
    exact ⟨move110341, price46713⟩
  · unfold CheckedAddress
    rw [target110342]
    exact ⟨move110342, price46713⟩
  · unfold CheckedAddress
    rw [target110343]
    exact ⟨move110343, price46713⟩

end Levine.RankThreeLowCharts.Chart1183
