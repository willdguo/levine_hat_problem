import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27337 : moveTest 27337 = true := by kernel_check_true
private theorem target27337 : target (flat 27337) = 6491 := of_decide_eq_true (by kernel_check_true)

private theorem move27338 : moveTest 27338 = true := by kernel_check_true
private theorem target27338 : target (flat 27338) = 6535 := of_decide_eq_true (by kernel_check_true)

private theorem move27339 : moveTest 27339 = true := by kernel_check_true
private theorem target27339 : target (flat 27339) = 6477 := of_decide_eq_true (by kernel_check_true)

private theorem move27340 : moveTest 27340 = true := by kernel_check_true
private theorem target27340 : target (flat 27340) = 6522 := of_decide_eq_true (by kernel_check_true)

private theorem move27341 : moveTest 27341 = true := by kernel_check_true
private theorem target27341 : target (flat 27341) = 6498 := of_decide_eq_true (by kernel_check_true)

private theorem move27342 : moveTest 27342 = true := by kernel_check_true
private theorem target27342 : target (flat 27342) = 6538 := of_decide_eq_true (by kernel_check_true)

private theorem move27343 : moveTest 27343 = true := by kernel_check_true
private theorem target27343 : target (flat 27343) = 6494 := of_decide_eq_true (by kernel_check_true)

private theorem move27344 : moveTest 27344 = true := by kernel_check_true
private theorem target27344 : target (flat 27344) = 6537 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 27337 ≤ a) (hi : a < 27345) :
    CheckedAddress a := by
  have choice : a = 27337 ∨ a = 27338 ∨ a = 27339 ∨ a = 27340 ∨ a = 27341 ∨ a = 27342 ∨ a = 27343 ∨ a = 27344 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27337]
    exact ⟨move27337, price6491⟩
  · unfold CheckedAddress
    rw [target27338]
    exact ⟨move27338, price6535⟩
  · unfold CheckedAddress
    rw [target27339]
    exact ⟨move27339, price6477⟩
  · unfold CheckedAddress
    rw [target27340]
    exact ⟨move27340, price6522⟩
  · unfold CheckedAddress
    rw [target27341]
    exact ⟨move27341, price6498⟩
  · unfold CheckedAddress
    rw [target27342]
    exact ⟨move27342, price6538⟩
  · unfold CheckedAddress
    rw [target27343]
    exact ⟨move27343, price6494⟩
  · unfold CheckedAddress
    rw [target27344]
    exact ⟨move27344, price6537⟩

end Levine.RankThreeLowCharts.Chart61
