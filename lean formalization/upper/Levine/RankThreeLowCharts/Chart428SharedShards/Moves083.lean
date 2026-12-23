import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68659 : moveTest 68659 = true := by kernel_check_true
private theorem target68659 : target (flat 68659) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68660 : moveTest 68660 = true := by kernel_check_true
private theorem target68660 : target (flat 68660) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68661 : moveTest 68661 = true := by kernel_check_true
private theorem target68661 : target (flat 68661) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68662 : moveTest 68662 = true := by kernel_check_true
private theorem target68662 : target (flat 68662) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68663 : moveTest 68663 = true := by kernel_check_true
private theorem target68663 : target (flat 68663) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68664 : moveTest 68664 = true := by kernel_check_true
private theorem target68664 : target (flat 68664) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68665 : moveTest 68665 = true := by kernel_check_true
private theorem target68665 : target (flat 68665) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68666 : moveTest 68666 = true := by kernel_check_true
private theorem target68666 : target (flat 68666) = 24092 := of_decide_eq_true (by kernel_check_true)

theorem moves83 (a : ℕ) (lo : 68659 ≤ a) (hi : a < 68667) :
    CheckedAddress a := by
  have choice : a = 68659 ∨ a = 68660 ∨ a = 68661 ∨ a = 68662 ∨ a = 68663 ∨ a = 68664 ∨ a = 68665 ∨ a = 68666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68659]
    exact ⟨move68659, price24106⟩
  · unfold CheckedAddress
    rw [target68660]
    exact ⟨move68660, price24106⟩
  · unfold CheckedAddress
    rw [target68661]
    exact ⟨move68661, price24090⟩
  · unfold CheckedAddress
    rw [target68662]
    exact ⟨move68662, price24090⟩
  · unfold CheckedAddress
    rw [target68663]
    exact ⟨move68663, price24094⟩
  · unfold CheckedAddress
    rw [target68664]
    exact ⟨move68664, price24094⟩
  · unfold CheckedAddress
    rw [target68665]
    exact ⟨move68665, price24096⟩
  · unfold CheckedAddress
    rw [target68666]
    exact ⟨move68666, price24092⟩

end Levine.RankThreeLowCharts.Chart428
