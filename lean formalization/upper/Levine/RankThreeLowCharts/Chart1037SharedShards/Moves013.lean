import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106711 : moveTest 106711 = true := by kernel_check_true
private theorem target106711 : target (flat 106711) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106712 : moveTest 106712 = true := by kernel_check_true
private theorem target106712 : target (flat 106712) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106713 : moveTest 106713 = true := by kernel_check_true
private theorem target106713 : target (flat 106713) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106714 : moveTest 106714 = true := by kernel_check_true
private theorem target106714 : target (flat 106714) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106715 : moveTest 106715 = true := by kernel_check_true
private theorem target106715 : target (flat 106715) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106716 : moveTest 106716 = true := by kernel_check_true
private theorem target106716 : target (flat 106716) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106717 : moveTest 106717 = true := by kernel_check_true
private theorem target106717 : target (flat 106717) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106718 : moveTest 106718 = true := by kernel_check_true
private theorem target106718 : target (flat 106718) = 45343 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 106711 ≤ a) (hi : a < 106719) :
    CheckedAddress a := by
  have choice : a = 106711 ∨ a = 106712 ∨ a = 106713 ∨ a = 106714 ∨ a = 106715 ∨ a = 106716 ∨ a = 106717 ∨ a = 106718 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106711]
    exact ⟨move106711, price45341⟩
  · unfold CheckedAddress
    rw [target106712]
    exact ⟨move106712, price45337⟩
  · unfold CheckedAddress
    rw [target106713]
    exact ⟨move106713, price45347⟩
  · unfold CheckedAddress
    rw [target106714]
    exact ⟨move106714, price45336⟩
  · unfold CheckedAddress
    rw [target106715]
    exact ⟨move106715, price45344⟩
  · unfold CheckedAddress
    rw [target106716]
    exact ⟨move106716, price45346⟩
  · unfold CheckedAddress
    rw [target106717]
    exact ⟨move106717, price45334⟩
  · unfold CheckedAddress
    rw [target106718]
    exact ⟨move106718, price45343⟩

end Levine.RankThreeLowCharts.Chart1037
