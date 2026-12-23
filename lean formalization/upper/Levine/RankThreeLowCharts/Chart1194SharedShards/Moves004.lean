import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110492 : moveTest 110492 = true := by kernel_check_true
private theorem target110492 : target (flat 110492) = 46771 := of_decide_eq_true (by kernel_check_true)

private theorem move110493 : moveTest 110493 = true := by kernel_check_true
private theorem target110493 : target (flat 110493) = 46733 := of_decide_eq_true (by kernel_check_true)

private theorem move110494 : moveTest 110494 = true := by kernel_check_true
private theorem target110494 : target (flat 110494) = 46769 := of_decide_eq_true (by kernel_check_true)

private theorem move110495 : moveTest 110495 = true := by kernel_check_true
private theorem target110495 : target (flat 110495) = 46759 := of_decide_eq_true (by kernel_check_true)

private theorem move110496 : moveTest 110496 = true := by kernel_check_true
private theorem target110496 : target (flat 110496) = 46772 := of_decide_eq_true (by kernel_check_true)

private theorem move110497 : moveTest 110497 = true := by kernel_check_true
private theorem target110497 : target (flat 110497) = 46742 := of_decide_eq_true (by kernel_check_true)

private theorem move110498 : moveTest 110498 = true := by kernel_check_true
private theorem target110498 : target (flat 110498) = 46775 := of_decide_eq_true (by kernel_check_true)

private theorem move110499 : moveTest 110499 = true := by kernel_check_true
private theorem target110499 : target (flat 110499) = 46747 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 110492 ≤ a) (hi : a < 110500) :
    CheckedAddress a := by
  have choice : a = 110492 ∨ a = 110493 ∨ a = 110494 ∨ a = 110495 ∨ a = 110496 ∨ a = 110497 ∨ a = 110498 ∨ a = 110499 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110492]
    exact ⟨move110492, price46771⟩
  · unfold CheckedAddress
    rw [target110493]
    exact ⟨move110493, price46733⟩
  · unfold CheckedAddress
    rw [target110494]
    exact ⟨move110494, price46769⟩
  · unfold CheckedAddress
    rw [target110495]
    exact ⟨move110495, price46759⟩
  · unfold CheckedAddress
    rw [target110496]
    exact ⟨move110496, price46772⟩
  · unfold CheckedAddress
    rw [target110497]
    exact ⟨move110497, price46742⟩
  · unfold CheckedAddress
    rw [target110498]
    exact ⟨move110498, price46775⟩
  · unfold CheckedAddress
    rw [target110499]
    exact ⟨move110499, price46747⟩

end Levine.RankThreeLowCharts.Chart1194
