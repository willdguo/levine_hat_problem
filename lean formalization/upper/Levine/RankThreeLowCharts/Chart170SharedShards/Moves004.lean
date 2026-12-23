import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40641 : moveTest 40641 = true := by kernel_check_true
private theorem target40641 : target (flat 40641) = 13421 := of_decide_eq_true (by kernel_check_true)

private theorem move40642 : moveTest 40642 = true := by kernel_check_true
private theorem target40642 : target (flat 40642) = 13408 := of_decide_eq_true (by kernel_check_true)

private theorem move40643 : moveTest 40643 = true := by kernel_check_true
private theorem target40643 : target (flat 40643) = 13390 := of_decide_eq_true (by kernel_check_true)

private theorem move40644 : moveTest 40644 = true := by kernel_check_true
private theorem target40644 : target (flat 40644) = 13402 := of_decide_eq_true (by kernel_check_true)

private theorem move40645 : moveTest 40645 = true := by kernel_check_true
private theorem target40645 : target (flat 40645) = 13396 := of_decide_eq_true (by kernel_check_true)

private theorem move40646 : moveTest 40646 = true := by kernel_check_true
private theorem target40646 : target (flat 40646) = 13415 := of_decide_eq_true (by kernel_check_true)

private theorem move40647 : moveTest 40647 = true := by kernel_check_true
private theorem target40647 : target (flat 40647) = 13406 := of_decide_eq_true (by kernel_check_true)

private theorem move40648 : moveTest 40648 = true := by kernel_check_true
private theorem target40648 : target (flat 40648) = 13416 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 40641 ≤ a) (hi : a < 40649) :
    CheckedAddress a := by
  have choice : a = 40641 ∨ a = 40642 ∨ a = 40643 ∨ a = 40644 ∨ a = 40645 ∨ a = 40646 ∨ a = 40647 ∨ a = 40648 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40641]
    exact ⟨move40641, price13421⟩
  · unfold CheckedAddress
    rw [target40642]
    exact ⟨move40642, price13408⟩
  · unfold CheckedAddress
    rw [target40643]
    exact ⟨move40643, price13390⟩
  · unfold CheckedAddress
    rw [target40644]
    exact ⟨move40644, price13402⟩
  · unfold CheckedAddress
    rw [target40645]
    exact ⟨move40645, price13396⟩
  · unfold CheckedAddress
    rw [target40646]
    exact ⟨move40646, price13415⟩
  · unfold CheckedAddress
    rw [target40647]
    exact ⟨move40647, price13406⟩
  · unfold CheckedAddress
    rw [target40648]
    exact ⟨move40648, price13416⟩

end Levine.RankThreeLowCharts.Chart170
