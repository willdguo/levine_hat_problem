import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74251 : moveTest 74251 = true := by kernel_check_true
private theorem target74251 : target (flat 74251) = 27739 := of_decide_eq_true (by kernel_check_true)

private theorem move74252 : moveTest 74252 = true := by kernel_check_true
private theorem target74252 : target (flat 74252) = 27730 := of_decide_eq_true (by kernel_check_true)

private theorem move74253 : moveTest 74253 = true := by kernel_check_true
private theorem target74253 : target (flat 74253) = 27726 := of_decide_eq_true (by kernel_check_true)

private theorem move74254 : moveTest 74254 = true := by kernel_check_true
private theorem target74254 : target (flat 74254) = 27717 := of_decide_eq_true (by kernel_check_true)

private theorem move74255 : moveTest 74255 = true := by kernel_check_true
private theorem target74255 : target (flat 74255) = 27727 := of_decide_eq_true (by kernel_check_true)

private theorem move74256 : moveTest 74256 = true := by kernel_check_true
private theorem target74256 : target (flat 74256) = 27721 := of_decide_eq_true (by kernel_check_true)

private theorem move74257 : moveTest 74257 = true := by kernel_check_true
private theorem target74257 : target (flat 74257) = 27720 := of_decide_eq_true (by kernel_check_true)

private theorem move74258 : moveTest 74258 = true := by kernel_check_true
private theorem target74258 : target (flat 74258) = 27725 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 74251 ≤ a) (hi : a < 74259) :
    CheckedAddress a := by
  have choice : a = 74251 ∨ a = 74252 ∨ a = 74253 ∨ a = 74254 ∨ a = 74255 ∨ a = 74256 ∨ a = 74257 ∨ a = 74258 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74251]
    exact ⟨move74251, price27739⟩
  · unfold CheckedAddress
    rw [target74252]
    exact ⟨move74252, price27730⟩
  · unfold CheckedAddress
    rw [target74253]
    exact ⟨move74253, price27726⟩
  · unfold CheckedAddress
    rw [target74254]
    exact ⟨move74254, price27717⟩
  · unfold CheckedAddress
    rw [target74255]
    exact ⟨move74255, price27727⟩
  · unfold CheckedAddress
    rw [target74256]
    exact ⟨move74256, price27721⟩
  · unfold CheckedAddress
    rw [target74257]
    exact ⟨move74257, price27720⟩
  · unfold CheckedAddress
    rw [target74258]
    exact ⟨move74258, price27725⟩

end Levine.RankThreeLowCharts.Chart462
