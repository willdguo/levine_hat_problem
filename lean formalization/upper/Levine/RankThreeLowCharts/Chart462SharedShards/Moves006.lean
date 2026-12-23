import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74219 : moveTest 74219 = true := by kernel_check_true
private theorem target74219 : target (flat 74219) = 27710 := of_decide_eq_true (by kernel_check_true)

private theorem move74220 : moveTest 74220 = true := by kernel_check_true
private theorem target74220 : target (flat 74220) = 27739 := of_decide_eq_true (by kernel_check_true)

private theorem move74221 : moveTest 74221 = true := by kernel_check_true
private theorem target74221 : target (flat 74221) = 27705 := of_decide_eq_true (by kernel_check_true)

private theorem move74222 : moveTest 74222 = true := by kernel_check_true
private theorem target74222 : target (flat 74222) = 27734 := of_decide_eq_true (by kernel_check_true)

private theorem move74223 : moveTest 74223 = true := by kernel_check_true
private theorem target74223 : target (flat 74223) = 27717 := of_decide_eq_true (by kernel_check_true)

private theorem move74224 : moveTest 74224 = true := by kernel_check_true
private theorem target74224 : target (flat 74224) = 27730 := of_decide_eq_true (by kernel_check_true)

private theorem move74225 : moveTest 74225 = true := by kernel_check_true
private theorem target74225 : target (flat 74225) = 27719 := of_decide_eq_true (by kernel_check_true)

private theorem move74226 : moveTest 74226 = true := by kernel_check_true
private theorem target74226 : target (flat 74226) = 27711 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 74219 ≤ a) (hi : a < 74227) :
    CheckedAddress a := by
  have choice : a = 74219 ∨ a = 74220 ∨ a = 74221 ∨ a = 74222 ∨ a = 74223 ∨ a = 74224 ∨ a = 74225 ∨ a = 74226 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74219]
    exact ⟨move74219, price27710⟩
  · unfold CheckedAddress
    rw [target74220]
    exact ⟨move74220, price27739⟩
  · unfold CheckedAddress
    rw [target74221]
    exact ⟨move74221, price27705⟩
  · unfold CheckedAddress
    rw [target74222]
    exact ⟨move74222, price27734⟩
  · unfold CheckedAddress
    rw [target74223]
    exact ⟨move74223, price27717⟩
  · unfold CheckedAddress
    rw [target74224]
    exact ⟨move74224, price27730⟩
  · unfold CheckedAddress
    rw [target74225]
    exact ⟨move74225, price27719⟩
  · unfold CheckedAddress
    rw [target74226]
    exact ⟨move74226, price27711⟩

end Levine.RankThreeLowCharts.Chart462
