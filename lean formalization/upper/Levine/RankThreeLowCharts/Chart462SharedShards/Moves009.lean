import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74243 : moveTest 74243 = true := by kernel_check_true
private theorem target74243 : target (flat 74243) = 27740 := of_decide_eq_true (by kernel_check_true)

private theorem move74244 : moveTest 74244 = true := by kernel_check_true
private theorem target74244 : target (flat 74244) = 27731 := of_decide_eq_true (by kernel_check_true)

private theorem move74245 : moveTest 74245 = true := by kernel_check_true
private theorem target74245 : target (flat 74245) = 27733 := of_decide_eq_true (by kernel_check_true)

private theorem move74246 : moveTest 74246 = true := by kernel_check_true
private theorem target74246 : target (flat 74246) = 27705 := of_decide_eq_true (by kernel_check_true)

private theorem move74247 : moveTest 74247 = true := by kernel_check_true
private theorem target74247 : target (flat 74247) = 27734 := of_decide_eq_true (by kernel_check_true)

private theorem move74248 : moveTest 74248 = true := by kernel_check_true
private theorem target74248 : target (flat 74248) = 27717 := of_decide_eq_true (by kernel_check_true)

private theorem move74249 : moveTest 74249 = true := by kernel_check_true
private theorem target74249 : target (flat 74249) = 27719 := of_decide_eq_true (by kernel_check_true)

private theorem move74250 : moveTest 74250 = true := by kernel_check_true
private theorem target74250 : target (flat 74250) = 27710 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 74243 ≤ a) (hi : a < 74251) :
    CheckedAddress a := by
  have choice : a = 74243 ∨ a = 74244 ∨ a = 74245 ∨ a = 74246 ∨ a = 74247 ∨ a = 74248 ∨ a = 74249 ∨ a = 74250 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74243]
    exact ⟨move74243, price27740⟩
  · unfold CheckedAddress
    rw [target74244]
    exact ⟨move74244, price27731⟩
  · unfold CheckedAddress
    rw [target74245]
    exact ⟨move74245, price27733⟩
  · unfold CheckedAddress
    rw [target74246]
    exact ⟨move74246, price27705⟩
  · unfold CheckedAddress
    rw [target74247]
    exact ⟨move74247, price27734⟩
  · unfold CheckedAddress
    rw [target74248]
    exact ⟨move74248, price27717⟩
  · unfold CheckedAddress
    rw [target74249]
    exact ⟨move74249, price27719⟩
  · unfold CheckedAddress
    rw [target74250]
    exact ⟨move74250, price27710⟩

end Levine.RankThreeLowCharts.Chart462
