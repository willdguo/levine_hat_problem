import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107659 : moveTest 107659 = true := by kernel_check_true
private theorem target107659 : target (flat 107659) = 45410 := of_decide_eq_true (by kernel_check_true)

private theorem move107660 : moveTest 107660 = true := by kernel_check_true
private theorem target107660 : target (flat 107660) = 45422 := of_decide_eq_true (by kernel_check_true)

private theorem move107661 : moveTest 107661 = true := by kernel_check_true
private theorem target107661 : target (flat 107661) = 45429 := of_decide_eq_true (by kernel_check_true)

private theorem move107662 : moveTest 107662 = true := by kernel_check_true
private theorem target107662 : target (flat 107662) = 45406 := of_decide_eq_true (by kernel_check_true)

private theorem move107663 : moveTest 107663 = true := by kernel_check_true
private theorem target107663 : target (flat 107663) = 45424 := of_decide_eq_true (by kernel_check_true)

private theorem move107664 : moveTest 107664 = true := by kernel_check_true
private theorem target107664 : target (flat 107664) = 45394 := of_decide_eq_true (by kernel_check_true)

private theorem move107665 : moveTest 107665 = true := by kernel_check_true
private theorem target107665 : target (flat 107665) = 45414 := of_decide_eq_true (by kernel_check_true)

private theorem move107666 : moveTest 107666 = true := by kernel_check_true
private theorem target107666 : target (flat 107666) = 45409 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 107659 ≤ a) (hi : a < 107667) :
    CheckedAddress a := by
  have choice : a = 107659 ∨ a = 107660 ∨ a = 107661 ∨ a = 107662 ∨ a = 107663 ∨ a = 107664 ∨ a = 107665 ∨ a = 107666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107659]
    exact ⟨move107659, price45410⟩
  · unfold CheckedAddress
    rw [target107660]
    exact ⟨move107660, price45422⟩
  · unfold CheckedAddress
    rw [target107661]
    exact ⟨move107661, price45429⟩
  · unfold CheckedAddress
    rw [target107662]
    exact ⟨move107662, price45406⟩
  · unfold CheckedAddress
    rw [target107663]
    exact ⟨move107663, price45424⟩
  · unfold CheckedAddress
    rw [target107664]
    exact ⟨move107664, price45394⟩
  · unfold CheckedAddress
    rw [target107665]
    exact ⟨move107665, price45414⟩
  · unfold CheckedAddress
    rw [target107666]
    exact ⟨move107666, price45409⟩

end Levine.RankThreeLowCharts.Chart1048
