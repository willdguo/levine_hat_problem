import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86041 : moveTest 86041 = true := by kernel_check_true
private theorem target86041 : target (flat 86041) = 34698 := of_decide_eq_true (by kernel_check_true)

private theorem move86042 : moveTest 86042 = true := by kernel_check_true
private theorem target86042 : target (flat 86042) = 34710 := of_decide_eq_true (by kernel_check_true)

private theorem move86043 : moveTest 86043 = true := by kernel_check_true
private theorem target86043 : target (flat 86043) = 34709 := of_decide_eq_true (by kernel_check_true)

private theorem move86044 : moveTest 86044 = true := by kernel_check_true
private theorem target86044 : target (flat 86044) = 34711 := of_decide_eq_true (by kernel_check_true)

private theorem move86045 : moveTest 86045 = true := by kernel_check_true
private theorem target86045 : target (flat 86045) = 34712 := of_decide_eq_true (by kernel_check_true)

private theorem move86046 : moveTest 86046 = true := by kernel_check_true
private theorem target86046 : target (flat 86046) = 34706 := of_decide_eq_true (by kernel_check_true)

private theorem move86047 : moveTest 86047 = true := by kernel_check_true
private theorem target86047 : target (flat 86047) = 34704 := of_decide_eq_true (by kernel_check_true)

private theorem move86048 : moveTest 86048 = true := by kernel_check_true
private theorem target86048 : target (flat 86048) = 34705 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 86041 ≤ a) (hi : a < 86049) :
    CheckedAddress a := by
  have choice : a = 86041 ∨ a = 86042 ∨ a = 86043 ∨ a = 86044 ∨ a = 86045 ∨ a = 86046 ∨ a = 86047 ∨ a = 86048 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86041]
    exact ⟨move86041, price34698⟩
  · unfold CheckedAddress
    rw [target86042]
    exact ⟨move86042, price34710⟩
  · unfold CheckedAddress
    rw [target86043]
    exact ⟨move86043, price34709⟩
  · unfold CheckedAddress
    rw [target86044]
    exact ⟨move86044, price34711⟩
  · unfold CheckedAddress
    rw [target86045]
    exact ⟨move86045, price34712⟩
  · unfold CheckedAddress
    rw [target86046]
    exact ⟨move86046, price34706⟩
  · unfold CheckedAddress
    rw [target86047]
    exact ⟨move86047, price34704⟩
  · unfold CheckedAddress
    rw [target86048]
    exact ⟨move86048, price34705⟩

end Levine.RankThreeLowCharts.Chart588
