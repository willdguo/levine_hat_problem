import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77655 : moveTest 77655 = true := by kernel_check_true
private theorem target77655 : target (flat 77655) = 29704 := of_decide_eq_true (by kernel_check_true)

private theorem move77656 : moveTest 77656 = true := by kernel_check_true
private theorem target77656 : target (flat 77656) = 29700 := of_decide_eq_true (by kernel_check_true)

private theorem move77657 : moveTest 77657 = true := by kernel_check_true
private theorem target77657 : target (flat 77657) = 29692 := of_decide_eq_true (by kernel_check_true)

private theorem move77658 : moveTest 77658 = true := by kernel_check_true
private theorem target77658 : target (flat 77658) = 29699 := of_decide_eq_true (by kernel_check_true)

private theorem move77659 : moveTest 77659 = true := by kernel_check_true
private theorem target77659 : target (flat 77659) = 29675 := of_decide_eq_true (by kernel_check_true)

private theorem move77660 : moveTest 77660 = true := by kernel_check_true
private theorem target77660 : target (flat 77660) = 29710 := of_decide_eq_true (by kernel_check_true)

private theorem move77661 : moveTest 77661 = true := by kernel_check_true
private theorem target77661 : target (flat 77661) = 29691 := of_decide_eq_true (by kernel_check_true)

private theorem move77662 : moveTest 77662 = true := by kernel_check_true
private theorem target77662 : target (flat 77662) = 29674 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 77655 ≤ a) (hi : a < 77663) :
    CheckedAddress a := by
  have choice : a = 77655 ∨ a = 77656 ∨ a = 77657 ∨ a = 77658 ∨ a = 77659 ∨ a = 77660 ∨ a = 77661 ∨ a = 77662 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77655]
    exact ⟨move77655, price29704⟩
  · unfold CheckedAddress
    rw [target77656]
    exact ⟨move77656, price29700⟩
  · unfold CheckedAddress
    rw [target77657]
    exact ⟨move77657, price29692⟩
  · unfold CheckedAddress
    rw [target77658]
    exact ⟨move77658, price29699⟩
  · unfold CheckedAddress
    rw [target77659]
    exact ⟨move77659, price29675⟩
  · unfold CheckedAddress
    rw [target77660]
    exact ⟨move77660, price29710⟩
  · unfold CheckedAddress
    rw [target77661]
    exact ⟨move77661, price29691⟩
  · unfold CheckedAddress
    rw [target77662]
    exact ⟨move77662, price29674⟩

end Levine.RankThreeLowCharts.Chart484
