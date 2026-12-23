import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107651 : moveTest 107651 = true := by kernel_check_true
private theorem target107651 : target (flat 107651) = 45424 := of_decide_eq_true (by kernel_check_true)

private theorem move107652 : moveTest 107652 = true := by kernel_check_true
private theorem target107652 : target (flat 107652) = 45414 := of_decide_eq_true (by kernel_check_true)

private theorem move107653 : moveTest 107653 = true := by kernel_check_true
private theorem target107653 : target (flat 107653) = 45409 := of_decide_eq_true (by kernel_check_true)

private theorem move107654 : moveTest 107654 = true := by kernel_check_true
private theorem target107654 : target (flat 107654) = 45402 := of_decide_eq_true (by kernel_check_true)

private theorem move107655 : moveTest 107655 = true := by kernel_check_true
private theorem target107655 : target (flat 107655) = 45430 := of_decide_eq_true (by kernel_check_true)

private theorem move107656 : moveTest 107656 = true := by kernel_check_true
private theorem target107656 : target (flat 107656) = 45423 := of_decide_eq_true (by kernel_check_true)

private theorem move107657 : moveTest 107657 = true := by kernel_check_true
private theorem target107657 : target (flat 107657) = 45422 := of_decide_eq_true (by kernel_check_true)

private theorem move107658 : moveTest 107658 = true := by kernel_check_true
private theorem target107658 : target (flat 107658) = 45410 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 107651 ≤ a) (hi : a < 107659) :
    CheckedAddress a := by
  have choice : a = 107651 ∨ a = 107652 ∨ a = 107653 ∨ a = 107654 ∨ a = 107655 ∨ a = 107656 ∨ a = 107657 ∨ a = 107658 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107651]
    exact ⟨move107651, price45424⟩
  · unfold CheckedAddress
    rw [target107652]
    exact ⟨move107652, price45414⟩
  · unfold CheckedAddress
    rw [target107653]
    exact ⟨move107653, price45409⟩
  · unfold CheckedAddress
    rw [target107654]
    exact ⟨move107654, price45402⟩
  · unfold CheckedAddress
    rw [target107655]
    exact ⟨move107655, price45430⟩
  · unfold CheckedAddress
    rw [target107656]
    exact ⟨move107656, price45423⟩
  · unfold CheckedAddress
    rw [target107657]
    exact ⟨move107657, price45422⟩
  · unfold CheckedAddress
    rw [target107658]
    exact ⟨move107658, price45410⟩

end Levine.RankThreeLowCharts.Chart1048
