import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107627 : moveTest 107627 = true := by kernel_check_true
private theorem target107627 : target (flat 107627) = 45402 := of_decide_eq_true (by kernel_check_true)

private theorem move107628 : moveTest 107628 = true := by kernel_check_true
private theorem target107628 : target (flat 107628) = 45422 := of_decide_eq_true (by kernel_check_true)

private theorem move107629 : moveTest 107629 = true := by kernel_check_true
private theorem target107629 : target (flat 107629) = 45430 := of_decide_eq_true (by kernel_check_true)

private theorem move107630 : moveTest 107630 = true := by kernel_check_true
private theorem target107630 : target (flat 107630) = 45423 := of_decide_eq_true (by kernel_check_true)

private theorem move107631 : moveTest 107631 = true := by kernel_check_true
private theorem target107631 : target (flat 107631) = 45395 := of_decide_eq_true (by kernel_check_true)

private theorem move107632 : moveTest 107632 = true := by kernel_check_true
private theorem target107632 : target (flat 107632) = 45410 := of_decide_eq_true (by kernel_check_true)

private theorem move107633 : moveTest 107633 = true := by kernel_check_true
private theorem target107633 : target (flat 107633) = 45413 := of_decide_eq_true (by kernel_check_true)

private theorem move107634 : moveTest 107634 = true := by kernel_check_true
private theorem target107634 : target (flat 107634) = 45408 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 107627 ≤ a) (hi : a < 107635) :
    CheckedAddress a := by
  have choice : a = 107627 ∨ a = 107628 ∨ a = 107629 ∨ a = 107630 ∨ a = 107631 ∨ a = 107632 ∨ a = 107633 ∨ a = 107634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107627]
    exact ⟨move107627, price45402⟩
  · unfold CheckedAddress
    rw [target107628]
    exact ⟨move107628, price45422⟩
  · unfold CheckedAddress
    rw [target107629]
    exact ⟨move107629, price45430⟩
  · unfold CheckedAddress
    rw [target107630]
    exact ⟨move107630, price45423⟩
  · unfold CheckedAddress
    rw [target107631]
    exact ⟨move107631, price45395⟩
  · unfold CheckedAddress
    rw [target107632]
    exact ⟨move107632, price45410⟩
  · unfold CheckedAddress
    rw [target107633]
    exact ⟨move107633, price45413⟩
  · unfold CheckedAddress
    rw [target107634]
    exact ⟨move107634, price45408⟩

end Levine.RankThreeLowCharts.Chart1048
