import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77663 : moveTest 77663 = true := by kernel_check_true
private theorem target77663 : target (flat 77663) = 29701 := of_decide_eq_true (by kernel_check_true)

private theorem move77664 : moveTest 77664 = true := by kernel_check_true
private theorem target77664 : target (flat 77664) = 29693 := of_decide_eq_true (by kernel_check_true)

private theorem move77665 : moveTest 77665 = true := by kernel_check_true
private theorem target77665 : target (flat 77665) = 29703 := of_decide_eq_true (by kernel_check_true)

private theorem move77666 : moveTest 77666 = true := by kernel_check_true
private theorem target77666 : target (flat 77666) = 29702 := of_decide_eq_true (by kernel_check_true)

private theorem move77667 : moveTest 77667 = true := by kernel_check_true
private theorem target77667 : target (flat 77667) = 29694 := of_decide_eq_true (by kernel_check_true)

private theorem move77668 : moveTest 77668 = true := by kernel_check_true
private theorem target77668 : target (flat 77668) = 29692 := of_decide_eq_true (by kernel_check_true)

private theorem move77669 : moveTest 77669 = true := by kernel_check_true
private theorem target77669 : target (flat 77669) = 29700 := of_decide_eq_true (by kernel_check_true)

private theorem move77670 : moveTest 77670 = true := by kernel_check_true
private theorem target77670 : target (flat 77670) = 29691 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 77663 ≤ a) (hi : a < 77671) :
    CheckedAddress a := by
  have choice : a = 77663 ∨ a = 77664 ∨ a = 77665 ∨ a = 77666 ∨ a = 77667 ∨ a = 77668 ∨ a = 77669 ∨ a = 77670 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77663]
    exact ⟨move77663, price29701⟩
  · unfold CheckedAddress
    rw [target77664]
    exact ⟨move77664, price29693⟩
  · unfold CheckedAddress
    rw [target77665]
    exact ⟨move77665, price29703⟩
  · unfold CheckedAddress
    rw [target77666]
    exact ⟨move77666, price29702⟩
  · unfold CheckedAddress
    rw [target77667]
    exact ⟨move77667, price29694⟩
  · unfold CheckedAddress
    rw [target77668]
    exact ⟨move77668, price29692⟩
  · unfold CheckedAddress
    rw [target77669]
    exact ⟨move77669, price29700⟩
  · unfold CheckedAddress
    rw [target77670]
    exact ⟨move77670, price29691⟩

end Levine.RankThreeLowCharts.Chart484
