import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107643 : moveTest 107643 = true := by kernel_check_true
private theorem target107643 : target (flat 107643) = 45395 := of_decide_eq_true (by kernel_check_true)

private theorem move107644 : moveTest 107644 = true := by kernel_check_true
private theorem target107644 : target (flat 107644) = 45408 := of_decide_eq_true (by kernel_check_true)

private theorem move107645 : moveTest 107645 = true := by kernel_check_true
private theorem target107645 : target (flat 107645) = 45408 := of_decide_eq_true (by kernel_check_true)

private theorem move107646 : moveTest 107646 = true := by kernel_check_true
private theorem target107646 : target (flat 107646) = 45413 := of_decide_eq_true (by kernel_check_true)

private theorem move107647 : moveTest 107647 = true := by kernel_check_true
private theorem target107647 : target (flat 107647) = 45413 := of_decide_eq_true (by kernel_check_true)

private theorem move107648 : moveTest 107648 = true := by kernel_check_true
private theorem target107648 : target (flat 107648) = 45430 := of_decide_eq_true (by kernel_check_true)

private theorem move107649 : moveTest 107649 = true := by kernel_check_true
private theorem target107649 : target (flat 107649) = 45423 := of_decide_eq_true (by kernel_check_true)

private theorem move107650 : moveTest 107650 = true := by kernel_check_true
private theorem target107650 : target (flat 107650) = 45429 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 107643 ≤ a) (hi : a < 107651) :
    CheckedAddress a := by
  have choice : a = 107643 ∨ a = 107644 ∨ a = 107645 ∨ a = 107646 ∨ a = 107647 ∨ a = 107648 ∨ a = 107649 ∨ a = 107650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107643]
    exact ⟨move107643, price45395⟩
  · unfold CheckedAddress
    rw [target107644]
    exact ⟨move107644, price45408⟩
  · unfold CheckedAddress
    rw [target107645]
    exact ⟨move107645, price45408⟩
  · unfold CheckedAddress
    rw [target107646]
    exact ⟨move107646, price45413⟩
  · unfold CheckedAddress
    rw [target107647]
    exact ⟨move107647, price45413⟩
  · unfold CheckedAddress
    rw [target107648]
    exact ⟨move107648, price45430⟩
  · unfold CheckedAddress
    rw [target107649]
    exact ⟨move107649, price45423⟩
  · unfold CheckedAddress
    rw [target107650]
    exact ⟨move107650, price45429⟩

end Levine.RankThreeLowCharts.Chart1048
