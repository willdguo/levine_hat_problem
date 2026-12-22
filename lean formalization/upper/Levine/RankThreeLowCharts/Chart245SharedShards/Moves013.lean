import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50131 : moveTest 50131 = true := by kernel_check_true
private theorem target50131 : target (flat 50131) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50132 : moveTest 50132 = true := by kernel_check_true
private theorem target50132 : target (flat 50132) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50133 : moveTest 50133 = true := by kernel_check_true
private theorem target50133 : target (flat 50133) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50134 : moveTest 50134 = true := by kernel_check_true
private theorem target50134 : target (flat 50134) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50135 : moveTest 50135 = true := by kernel_check_true
private theorem target50135 : target (flat 50135) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50136 : moveTest 50136 = true := by kernel_check_true
private theorem target50136 : target (flat 50136) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50137 : moveTest 50137 = true := by kernel_check_true
private theorem target50137 : target (flat 50137) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50138 : moveTest 50138 = true := by kernel_check_true
private theorem target50138 : target (flat 50138) = 17124 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 50131 ≤ a) (hi : a < 50139) :
    CheckedAddress a := by
  have choice : a = 50131 ∨ a = 50132 ∨ a = 50133 ∨ a = 50134 ∨ a = 50135 ∨ a = 50136 ∨ a = 50137 ∨ a = 50138 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50131]
    exact ⟨move50131, price17109⟩
  · unfold CheckedAddress
    rw [target50132]
    exact ⟨move50132, price17114⟩
  · unfold CheckedAddress
    rw [target50133]
    exact ⟨move50133, price17112⟩
  · unfold CheckedAddress
    rw [target50134]
    exact ⟨move50134, price17120⟩
  · unfold CheckedAddress
    rw [target50135]
    exact ⟨move50135, price17119⟩
  · unfold CheckedAddress
    rw [target50136]
    exact ⟨move50136, price17125⟩
  · unfold CheckedAddress
    rw [target50137]
    exact ⟨move50137, price17123⟩
  · unfold CheckedAddress
    rw [target50138]
    exact ⟨move50138, price17124⟩

end Levine.RankThreeLowCharts.Chart245
