import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107619 : moveTest 107619 = true := by kernel_check_true
private theorem target107619 : target (flat 107619) = 45414 := of_decide_eq_true (by kernel_check_true)

private theorem move107620 : moveTest 107620 = true := by kernel_check_true
private theorem target107620 : target (flat 107620) = 45414 := of_decide_eq_true (by kernel_check_true)

private theorem move107621 : moveTest 107621 = true := by kernel_check_true
private theorem target107621 : target (flat 107621) = 45429 := of_decide_eq_true (by kernel_check_true)

private theorem move107622 : moveTest 107622 = true := by kernel_check_true
private theorem target107622 : target (flat 107622) = 45424 := of_decide_eq_true (by kernel_check_true)

private theorem move107623 : moveTest 107623 = true := by kernel_check_true
private theorem target107623 : target (flat 107623) = 45430 := of_decide_eq_true (by kernel_check_true)

private theorem move107624 : moveTest 107624 = true := by kernel_check_true
private theorem target107624 : target (flat 107624) = 45423 := of_decide_eq_true (by kernel_check_true)

private theorem move107625 : moveTest 107625 = true := by kernel_check_true
private theorem target107625 : target (flat 107625) = 45413 := of_decide_eq_true (by kernel_check_true)

private theorem move107626 : moveTest 107626 = true := by kernel_check_true
private theorem target107626 : target (flat 107626) = 45408 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 107619 ≤ a) (hi : a < 107627) :
    CheckedAddress a := by
  have choice : a = 107619 ∨ a = 107620 ∨ a = 107621 ∨ a = 107622 ∨ a = 107623 ∨ a = 107624 ∨ a = 107625 ∨ a = 107626 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107619]
    exact ⟨move107619, price45414⟩
  · unfold CheckedAddress
    rw [target107620]
    exact ⟨move107620, price45414⟩
  · unfold CheckedAddress
    rw [target107621]
    exact ⟨move107621, price45429⟩
  · unfold CheckedAddress
    rw [target107622]
    exact ⟨move107622, price45424⟩
  · unfold CheckedAddress
    rw [target107623]
    exact ⟨move107623, price45430⟩
  · unfold CheckedAddress
    rw [target107624]
    exact ⟨move107624, price45423⟩
  · unfold CheckedAddress
    rw [target107625]
    exact ⟨move107625, price45413⟩
  · unfold CheckedAddress
    rw [target107626]
    exact ⟨move107626, price45408⟩

end Levine.RankThreeLowCharts.Chart1048
