import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106695 : moveTest 106695 = true := by kernel_check_true
private theorem target106695 : target (flat 106695) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106696 : moveTest 106696 = true := by kernel_check_true
private theorem target106696 : target (flat 106696) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106697 : moveTest 106697 = true := by kernel_check_true
private theorem target106697 : target (flat 106697) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106698 : moveTest 106698 = true := by kernel_check_true
private theorem target106698 : target (flat 106698) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106699 : moveTest 106699 = true := by kernel_check_true
private theorem target106699 : target (flat 106699) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106700 : moveTest 106700 = true := by kernel_check_true
private theorem target106700 : target (flat 106700) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106701 : moveTest 106701 = true := by kernel_check_true
private theorem target106701 : target (flat 106701) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106702 : moveTest 106702 = true := by kernel_check_true
private theorem target106702 : target (flat 106702) = 45334 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 106695 ≤ a) (hi : a < 106703) :
    CheckedAddress a := by
  have choice : a = 106695 ∨ a = 106696 ∨ a = 106697 ∨ a = 106698 ∨ a = 106699 ∨ a = 106700 ∨ a = 106701 ∨ a = 106702 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106695]
    exact ⟨move106695, price45343⟩
  · unfold CheckedAddress
    rw [target106696]
    exact ⟨move106696, price45347⟩
  · unfold CheckedAddress
    rw [target106697]
    exact ⟨move106697, price45326⟩
  · unfold CheckedAddress
    rw [target106698]
    exact ⟨move106698, price45324⟩
  · unfold CheckedAddress
    rw [target106699]
    exact ⟨move106699, price45341⟩
  · unfold CheckedAddress
    rw [target106700]
    exact ⟨move106700, price45337⟩
  · unfold CheckedAddress
    rw [target106701]
    exact ⟨move106701, price45343⟩
  · unfold CheckedAddress
    rw [target106702]
    exact ⟨move106702, price45334⟩

end Levine.RankThreeLowCharts.Chart1037
