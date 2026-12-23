import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104770 : moveTest 104770 = true := by kernel_check_true
private theorem target104770 : target (flat 104770) = 45158 := of_decide_eq_true (by kernel_check_true)

private theorem move104771 : moveTest 104771 = true := by kernel_check_true
private theorem target104771 : target (flat 104771) = 45156 := of_decide_eq_true (by kernel_check_true)

private theorem move104772 : moveTest 104772 = true := by kernel_check_true
private theorem target104772 : target (flat 104772) = 45127 := of_decide_eq_true (by kernel_check_true)

private theorem move104773 : moveTest 104773 = true := by kernel_check_true
private theorem target104773 : target (flat 104773) = 45124 := of_decide_eq_true (by kernel_check_true)

private theorem move104774 : moveTest 104774 = true := by kernel_check_true
private theorem target104774 : target (flat 104774) = 45164 := of_decide_eq_true (by kernel_check_true)

private theorem move104775 : moveTest 104775 = true := by kernel_check_true
private theorem target104775 : target (flat 104775) = 45163 := of_decide_eq_true (by kernel_check_true)

private theorem move104776 : moveTest 104776 = true := by kernel_check_true
private theorem target104776 : target (flat 104776) = 45134 := of_decide_eq_true (by kernel_check_true)

private theorem move104777 : moveTest 104777 = true := by kernel_check_true
private theorem target104777 : target (flat 104777) = 45162 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 104770 ≤ a) (hi : a < 104778) :
    CheckedAddress a := by
  have choice : a = 104770 ∨ a = 104771 ∨ a = 104772 ∨ a = 104773 ∨ a = 104774 ∨ a = 104775 ∨ a = 104776 ∨ a = 104777 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104770]
    exact ⟨move104770, price45158⟩
  · unfold CheckedAddress
    rw [target104771]
    exact ⟨move104771, price45156⟩
  · unfold CheckedAddress
    rw [target104772]
    exact ⟨move104772, price45127⟩
  · unfold CheckedAddress
    rw [target104773]
    exact ⟨move104773, price45124⟩
  · unfold CheckedAddress
    rw [target104774]
    exact ⟨move104774, price45164⟩
  · unfold CheckedAddress
    rw [target104775]
    exact ⟨move104775, price45163⟩
  · unfold CheckedAddress
    rw [target104776]
    exact ⟨move104776, price45134⟩
  · unfold CheckedAddress
    rw [target104777]
    exact ⟨move104777, price45162⟩

end Levine.RankThreeLowCharts.Chart1027
