import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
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

private theorem move106783 : moveTest 106783 = true := by kernel_check_true
private theorem target106783 : target (flat 106783) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106784 : moveTest 106784 = true := by kernel_check_true
private theorem target106784 : target (flat 106784) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106785 : moveTest 106785 = true := by kernel_check_true
private theorem target106785 : target (flat 106785) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106786 : moveTest 106786 = true := by kernel_check_true
private theorem target106786 : target (flat 106786) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106787 : moveTest 106787 = true := by kernel_check_true
private theorem target106787 : target (flat 106787) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106788 : moveTest 106788 = true := by kernel_check_true
private theorem target106788 : target (flat 106788) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106789 : moveTest 106789 = true := by kernel_check_true
private theorem target106789 : target (flat 106789) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106790 : moveTest 106790 = true := by kernel_check_true
private theorem target106790 : target (flat 106790) = 45336 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 106783 ≤ a) (hi : a < 106791) :
    CheckedAddress a := by
  have choice : a = 106783 ∨ a = 106784 ∨ a = 106785 ∨ a = 106786 ∨ a = 106787 ∨ a = 106788 ∨ a = 106789 ∨ a = 106790 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106783]
    exact ⟨move106783, price45324⟩
  · unfold CheckedAddress
    rw [target106784]
    exact ⟨move106784, price45341⟩
  · unfold CheckedAddress
    rw [target106785]
    exact ⟨move106785, price45337⟩
  · unfold CheckedAddress
    rw [target106786]
    exact ⟨move106786, price45344⟩
  · unfold CheckedAddress
    rw [target106787]
    exact ⟨move106787, price45334⟩
  · unfold CheckedAddress
    rw [target106788]
    exact ⟨move106788, price45347⟩
  · unfold CheckedAddress
    rw [target106789]
    exact ⟨move106789, price45343⟩
  · unfold CheckedAddress
    rw [target106790]
    exact ⟨move106790, price45336⟩

end Levine.RankThreeLowCharts.Chart1037
