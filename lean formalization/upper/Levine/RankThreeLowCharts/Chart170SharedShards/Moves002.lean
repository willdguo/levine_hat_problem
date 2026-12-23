import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40625 : moveTest 40625 = true := by kernel_check_true
private theorem target40625 : target (flat 40625) = 13422 := of_decide_eq_true (by kernel_check_true)

private theorem move40626 : moveTest 40626 = true := by kernel_check_true
private theorem target40626 : target (flat 40626) = 13409 := of_decide_eq_true (by kernel_check_true)

private theorem move40627 : moveTest 40627 = true := by kernel_check_true
private theorem target40627 : target (flat 40627) = 13414 := of_decide_eq_true (by kernel_check_true)

private theorem move40628 : moveTest 40628 = true := by kernel_check_true
private theorem target40628 : target (flat 40628) = 13400 := of_decide_eq_true (by kernel_check_true)

private theorem move40629 : moveTest 40629 = true := by kernel_check_true
private theorem target40629 : target (flat 40629) = 13420 := of_decide_eq_true (by kernel_check_true)

private theorem move40630 : moveTest 40630 = true := by kernel_check_true
private theorem target40630 : target (flat 40630) = 13405 := of_decide_eq_true (by kernel_check_true)

private theorem move40631 : moveTest 40631 = true := by kernel_check_true
private theorem target40631 : target (flat 40631) = 13395 := of_decide_eq_true (by kernel_check_true)

private theorem move40632 : moveTest 40632 = true := by kernel_check_true
private theorem target40632 : target (flat 40632) = 13424 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 40625 ≤ a) (hi : a < 40633) :
    CheckedAddress a := by
  have choice : a = 40625 ∨ a = 40626 ∨ a = 40627 ∨ a = 40628 ∨ a = 40629 ∨ a = 40630 ∨ a = 40631 ∨ a = 40632 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40625]
    exact ⟨move40625, price13422⟩
  · unfold CheckedAddress
    rw [target40626]
    exact ⟨move40626, price13409⟩
  · unfold CheckedAddress
    rw [target40627]
    exact ⟨move40627, price13414⟩
  · unfold CheckedAddress
    rw [target40628]
    exact ⟨move40628, price13400⟩
  · unfold CheckedAddress
    rw [target40629]
    exact ⟨move40629, price13420⟩
  · unfold CheckedAddress
    rw [target40630]
    exact ⟨move40630, price13405⟩
  · unfold CheckedAddress
    rw [target40631]
    exact ⟨move40631, price13395⟩
  · unfold CheckedAddress
    rw [target40632]
    exact ⟨move40632, price13424⟩

end Levine.RankThreeLowCharts.Chart170
