import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27209 : moveTest 27209 = true := by kernel_check_true
private theorem target27209 : target (flat 27209) = 6539 := of_decide_eq_true (by kernel_check_true)

private theorem move27210 : moveTest 27210 = true := by kernel_check_true
private theorem target27210 : target (flat 27210) = 6503 := of_decide_eq_true (by kernel_check_true)

private theorem move27211 : moveTest 27211 = true := by kernel_check_true
private theorem target27211 : target (flat 27211) = 6511 := of_decide_eq_true (by kernel_check_true)

private theorem move27212 : moveTest 27212 = true := by kernel_check_true
private theorem target27212 : target (flat 27212) = 6545 := of_decide_eq_true (by kernel_check_true)

private theorem move27213 : moveTest 27213 = true := by kernel_check_true
private theorem target27213 : target (flat 27213) = 6508 := of_decide_eq_true (by kernel_check_true)

private theorem move27214 : moveTest 27214 = true := by kernel_check_true
private theorem target27214 : target (flat 27214) = 6543 := of_decide_eq_true (by kernel_check_true)

private theorem move27215 : moveTest 27215 = true := by kernel_check_true
private theorem target27215 : target (flat 27215) = 6484 := of_decide_eq_true (by kernel_check_true)

private theorem move27216 : moveTest 27216 = true := by kernel_check_true
private theorem target27216 : target (flat 27216) = 6529 := of_decide_eq_true (by kernel_check_true)

private theorem move27217 : moveTest 27217 = true := by kernel_check_true
private theorem target27217 : target (flat 27217) = 6490 := of_decide_eq_true (by kernel_check_true)

private theorem move27218 : moveTest 27218 = true := by kernel_check_true
private theorem target27218 : target (flat 27218) = 6512 := of_decide_eq_true (by kernel_check_true)

private theorem move27219 : moveTest 27219 = true := by kernel_check_true
private theorem target27219 : target (flat 27219) = 6546 := of_decide_eq_true (by kernel_check_true)

private theorem move27220 : moveTest 27220 = true := by kernel_check_true
private theorem target27220 : target (flat 27220) = 6517 := of_decide_eq_true (by kernel_check_true)

private theorem move27221 : moveTest 27221 = true := by kernel_check_true
private theorem target27221 : target (flat 27221) = 6548 := of_decide_eq_true (by kernel_check_true)

private theorem move27222 : moveTest 27222 = true := by kernel_check_true
private theorem target27222 : target (flat 27222) = 6504 := of_decide_eq_true (by kernel_check_true)

private theorem move27223 : moveTest 27223 = true := by kernel_check_true
private theorem target27223 : target (flat 27223) = 6499 := of_decide_eq_true (by kernel_check_true)

private theorem move27224 : moveTest 27224 = true := by kernel_check_true
private theorem target27224 : target (flat 27224) = 6478 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 27209 ≤ a) (hi : a < 27225) :
    CheckedAddress a := by
  have choice : a = 27209 ∨ a = 27210 ∨ a = 27211 ∨ a = 27212 ∨ a = 27213 ∨ a = 27214 ∨ a = 27215 ∨ a = 27216 ∨ a = 27217 ∨ a = 27218 ∨ a = 27219 ∨ a = 27220 ∨ a = 27221 ∨ a = 27222 ∨ a = 27223 ∨ a = 27224 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27209]
    exact ⟨move27209, price6539⟩
  · unfold CheckedAddress
    rw [target27210]
    exact ⟨move27210, price6503⟩
  · unfold CheckedAddress
    rw [target27211]
    exact ⟨move27211, price6511⟩
  · unfold CheckedAddress
    rw [target27212]
    exact ⟨move27212, price6545⟩
  · unfold CheckedAddress
    rw [target27213]
    exact ⟨move27213, price6508⟩
  · unfold CheckedAddress
    rw [target27214]
    exact ⟨move27214, price6543⟩
  · unfold CheckedAddress
    rw [target27215]
    exact ⟨move27215, price6484⟩
  · unfold CheckedAddress
    rw [target27216]
    exact ⟨move27216, price6529⟩
  · unfold CheckedAddress
    rw [target27217]
    exact ⟨move27217, price6490⟩
  · unfold CheckedAddress
    rw [target27218]
    exact ⟨move27218, price6512⟩
  · unfold CheckedAddress
    rw [target27219]
    exact ⟨move27219, price6546⟩
  · unfold CheckedAddress
    rw [target27220]
    exact ⟨move27220, price6517⟩
  · unfold CheckedAddress
    rw [target27221]
    exact ⟨move27221, price6548⟩
  · unfold CheckedAddress
    rw [target27222]
    exact ⟨move27222, price6504⟩
  · unfold CheckedAddress
    rw [target27223]
    exact ⟨move27223, price6499⟩
  · unfold CheckedAddress
    rw [target27224]
    exact ⟨move27224, price6478⟩

end Levine.RankThreeLowCharts.Chart61
