import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86189 : moveTest 86189 = true := by kernel_check_true
private theorem target86189 : target (flat 86189) = 34866 := of_decide_eq_true (by kernel_check_true)

private theorem move86190 : moveTest 86190 = true := by kernel_check_true
private theorem target86190 : target (flat 86190) = 34844 := of_decide_eq_true (by kernel_check_true)

private theorem move86191 : moveTest 86191 = true := by kernel_check_true
private theorem target86191 : target (flat 86191) = 34876 := of_decide_eq_true (by kernel_check_true)

private theorem move86192 : moveTest 86192 = true := by kernel_check_true
private theorem target86192 : target (flat 86192) = 34847 := of_decide_eq_true (by kernel_check_true)

private theorem move86193 : moveTest 86193 = true := by kernel_check_true
private theorem target86193 : target (flat 86193) = 34868 := of_decide_eq_true (by kernel_check_true)

private theorem move86194 : moveTest 86194 = true := by kernel_check_true
private theorem target86194 : target (flat 86194) = 34879 := of_decide_eq_true (by kernel_check_true)

private theorem move86195 : moveTest 86195 = true := by kernel_check_true
private theorem target86195 : target (flat 86195) = 34869 := of_decide_eq_true (by kernel_check_true)

private theorem move86196 : moveTest 86196 = true := by kernel_check_true
private theorem target86196 : target (flat 86196) = 34848 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 86189 ≤ a) (hi : a < 86197) :
    CheckedAddress a := by
  have choice : a = 86189 ∨ a = 86190 ∨ a = 86191 ∨ a = 86192 ∨ a = 86193 ∨ a = 86194 ∨ a = 86195 ∨ a = 86196 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86189]
    exact ⟨move86189, price34866⟩
  · unfold CheckedAddress
    rw [target86190]
    exact ⟨move86190, price34844⟩
  · unfold CheckedAddress
    rw [target86191]
    exact ⟨move86191, price34876⟩
  · unfold CheckedAddress
    rw [target86192]
    exact ⟨move86192, price34847⟩
  · unfold CheckedAddress
    rw [target86193]
    exact ⟨move86193, price34868⟩
  · unfold CheckedAddress
    rw [target86194]
    exact ⟨move86194, price34879⟩
  · unfold CheckedAddress
    rw [target86195]
    exact ⟨move86195, price34869⟩
  · unfold CheckedAddress
    rw [target86196]
    exact ⟨move86196, price34848⟩

end Levine.RankThreeLowCharts.Chart593
