import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74259 : moveTest 74259 = true := by kernel_check_true
private theorem target74259 : target (flat 74259) = 27716 := of_decide_eq_true (by kernel_check_true)

private theorem move74260 : moveTest 74260 = true := by kernel_check_true
private theorem target74260 : target (flat 74260) = 27724 := of_decide_eq_true (by kernel_check_true)

private theorem move74261 : moveTest 74261 = true := by kernel_check_true
private theorem target74261 : target (flat 74261) = 27708 := of_decide_eq_true (by kernel_check_true)

private theorem move74262 : moveTest 74262 = true := by kernel_check_true
private theorem target74262 : target (flat 74262) = 27737 := of_decide_eq_true (by kernel_check_true)

private theorem move74263 : moveTest 74263 = true := by kernel_check_true
private theorem target74263 : target (flat 74263) = 27704 := of_decide_eq_true (by kernel_check_true)

private theorem move74264 : moveTest 74264 = true := by kernel_check_true
private theorem target74264 : target (flat 74264) = 27716 := of_decide_eq_true (by kernel_check_true)

private theorem move74265 : moveTest 74265 = true := by kernel_check_true
private theorem target74265 : target (flat 74265) = 27728 := of_decide_eq_true (by kernel_check_true)

private theorem move74266 : moveTest 74266 = true := by kernel_check_true
private theorem target74266 : target (flat 74266) = 27718 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 74259 ≤ a) (hi : a < 74267) :
    CheckedAddress a := by
  have choice : a = 74259 ∨ a = 74260 ∨ a = 74261 ∨ a = 74262 ∨ a = 74263 ∨ a = 74264 ∨ a = 74265 ∨ a = 74266 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74259]
    exact ⟨move74259, price27716⟩
  · unfold CheckedAddress
    rw [target74260]
    exact ⟨move74260, price27724⟩
  · unfold CheckedAddress
    rw [target74261]
    exact ⟨move74261, price27708⟩
  · unfold CheckedAddress
    rw [target74262]
    exact ⟨move74262, price27737⟩
  · unfold CheckedAddress
    rw [target74263]
    exact ⟨move74263, price27704⟩
  · unfold CheckedAddress
    rw [target74264]
    exact ⟨move74264, price27716⟩
  · unfold CheckedAddress
    rw [target74265]
    exact ⟨move74265, price27728⟩
  · unfold CheckedAddress
    rw [target74266]
    exact ⟨move74266, price27718⟩

end Levine.RankThreeLowCharts.Chart462
