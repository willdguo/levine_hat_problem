import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40649 : moveTest 40649 = true := by kernel_check_true
private theorem target40649 : target (flat 40649) = 13407 := of_decide_eq_true (by kernel_check_true)

private theorem move40650 : moveTest 40650 = true := by kernel_check_true
private theorem target40650 : target (flat 40650) = 13414 := of_decide_eq_true (by kernel_check_true)

private theorem move40651 : moveTest 40651 = true := by kernel_check_true
private theorem target40651 : target (flat 40651) = 13400 := of_decide_eq_true (by kernel_check_true)

private theorem move40652 : moveTest 40652 = true := by kernel_check_true
private theorem target40652 : target (flat 40652) = 13420 := of_decide_eq_true (by kernel_check_true)

private theorem move40653 : moveTest 40653 = true := by kernel_check_true
private theorem target40653 : target (flat 40653) = 13405 := of_decide_eq_true (by kernel_check_true)

private theorem move40654 : moveTest 40654 = true := by kernel_check_true
private theorem target40654 : target (flat 40654) = 13395 := of_decide_eq_true (by kernel_check_true)

private theorem move40655 : moveTest 40655 = true := by kernel_check_true
private theorem target40655 : target (flat 40655) = 13424 := of_decide_eq_true (by kernel_check_true)

private theorem move40656 : moveTest 40656 = true := by kernel_check_true
private theorem target40656 : target (flat 40656) = 13411 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 40649 ≤ a) (hi : a < 40657) :
    CheckedAddress a := by
  have choice : a = 40649 ∨ a = 40650 ∨ a = 40651 ∨ a = 40652 ∨ a = 40653 ∨ a = 40654 ∨ a = 40655 ∨ a = 40656 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40649]
    exact ⟨move40649, price13407⟩
  · unfold CheckedAddress
    rw [target40650]
    exact ⟨move40650, price13414⟩
  · unfold CheckedAddress
    rw [target40651]
    exact ⟨move40651, price13400⟩
  · unfold CheckedAddress
    rw [target40652]
    exact ⟨move40652, price13420⟩
  · unfold CheckedAddress
    rw [target40653]
    exact ⟨move40653, price13405⟩
  · unfold CheckedAddress
    rw [target40654]
    exact ⟨move40654, price13395⟩
  · unfold CheckedAddress
    rw [target40655]
    exact ⟨move40655, price13424⟩
  · unfold CheckedAddress
    rw [target40656]
    exact ⟨move40656, price13411⟩

end Levine.RankThreeLowCharts.Chart170
