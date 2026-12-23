import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74179 : moveTest 74179 = true := by kernel_check_true
private theorem target74179 : target (flat 74179) = 27726 := of_decide_eq_true (by kernel_check_true)

private theorem move74180 : moveTest 74180 = true := by kernel_check_true
private theorem target74180 : target (flat 74180) = 27730 := of_decide_eq_true (by kernel_check_true)

private theorem move74181 : moveTest 74181 = true := by kernel_check_true
private theorem target74181 : target (flat 74181) = 27715 := of_decide_eq_true (by kernel_check_true)

private theorem move74182 : moveTest 74182 = true := by kernel_check_true
private theorem target74182 : target (flat 74182) = 27711 := of_decide_eq_true (by kernel_check_true)

private theorem move74183 : moveTest 74183 = true := by kernel_check_true
private theorem target74183 : target (flat 74183) = 27740 := of_decide_eq_true (by kernel_check_true)

private theorem move74184 : moveTest 74184 = true := by kernel_check_true
private theorem target74184 : target (flat 74184) = 27727 := of_decide_eq_true (by kernel_check_true)

private theorem move74185 : moveTest 74185 = true := by kernel_check_true
private theorem target74185 : target (flat 74185) = 27731 := of_decide_eq_true (by kernel_check_true)

private theorem move74186 : moveTest 74186 = true := by kernel_check_true
private theorem target74186 : target (flat 74186) = 27733 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 74179 ≤ a) (hi : a < 74187) :
    CheckedAddress a := by
  have choice : a = 74179 ∨ a = 74180 ∨ a = 74181 ∨ a = 74182 ∨ a = 74183 ∨ a = 74184 ∨ a = 74185 ∨ a = 74186 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74179]
    exact ⟨move74179, price27726⟩
  · unfold CheckedAddress
    rw [target74180]
    exact ⟨move74180, price27730⟩
  · unfold CheckedAddress
    rw [target74181]
    exact ⟨move74181, price27715⟩
  · unfold CheckedAddress
    rw [target74182]
    exact ⟨move74182, price27711⟩
  · unfold CheckedAddress
    rw [target74183]
    exact ⟨move74183, price27740⟩
  · unfold CheckedAddress
    rw [target74184]
    exact ⟨move74184, price27727⟩
  · unfold CheckedAddress
    rw [target74185]
    exact ⟨move74185, price27731⟩
  · unfold CheckedAddress
    rw [target74186]
    exact ⟨move74186, price27733⟩

end Levine.RankThreeLowCharts.Chart462
