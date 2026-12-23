import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115237 : moveTest 115237 = true := by kernel_check_true
private theorem target115237 : target (flat 115237) = 50270 := of_decide_eq_true (by kernel_check_true)

private theorem move115238 : moveTest 115238 = true := by kernel_check_true
private theorem target115238 : target (flat 115238) = 50278 := of_decide_eq_true (by kernel_check_true)

private theorem move115239 : moveTest 115239 = true := by kernel_check_true
private theorem target115239 : target (flat 115239) = 50270 := of_decide_eq_true (by kernel_check_true)

private theorem move115240 : moveTest 115240 = true := by kernel_check_true
private theorem target115240 : target (flat 115240) = 50278 := of_decide_eq_true (by kernel_check_true)

private theorem move115241 : moveTest 115241 = true := by kernel_check_true
private theorem target115241 : target (flat 115241) = 50270 := of_decide_eq_true (by kernel_check_true)

private theorem move115242 : moveTest 115242 = true := by kernel_check_true
private theorem target115242 : target (flat 115242) = 50278 := of_decide_eq_true (by kernel_check_true)

private theorem move115243 : moveTest 115243 = true := by kernel_check_true
private theorem target115243 : target (flat 115243) = 50270 := of_decide_eq_true (by kernel_check_true)

private theorem move115244 : moveTest 115244 = true := by kernel_check_true
private theorem target115244 : target (flat 115244) = 50278 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 115237 ≤ a) (hi : a < 115245) :
    CheckedAddress a := by
  have choice : a = 115237 ∨ a = 115238 ∨ a = 115239 ∨ a = 115240 ∨ a = 115241 ∨ a = 115242 ∨ a = 115243 ∨ a = 115244 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115237]
    exact ⟨move115237, price50270⟩
  · unfold CheckedAddress
    rw [target115238]
    exact ⟨move115238, price50278⟩
  · unfold CheckedAddress
    rw [target115239]
    exact ⟨move115239, price50270⟩
  · unfold CheckedAddress
    rw [target115240]
    exact ⟨move115240, price50278⟩
  · unfold CheckedAddress
    rw [target115241]
    exact ⟨move115241, price50270⟩
  · unfold CheckedAddress
    rw [target115242]
    exact ⟨move115242, price50278⟩
  · unfold CheckedAddress
    rw [target115243]
    exact ⟨move115243, price50270⟩
  · unfold CheckedAddress
    rw [target115244]
    exact ⟨move115244, price50278⟩

end Levine.RankThreeLowCharts.Chart1479
