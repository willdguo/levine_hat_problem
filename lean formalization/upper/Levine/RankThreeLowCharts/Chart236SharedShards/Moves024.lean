import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48350 : moveTest 48350 = true := by kernel_check_true
private theorem target48350 : target (flat 48350) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48351 : moveTest 48351 = true := by kernel_check_true
private theorem target48351 : target (flat 48351) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48352 : moveTest 48352 = true := by kernel_check_true
private theorem target48352 : target (flat 48352) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48353 : moveTest 48353 = true := by kernel_check_true
private theorem target48353 : target (flat 48353) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48354 : moveTest 48354 = true := by kernel_check_true
private theorem target48354 : target (flat 48354) = 16911 := of_decide_eq_true (by kernel_check_true)

private theorem move48355 : moveTest 48355 = true := by kernel_check_true
private theorem target48355 : target (flat 48355) = 16926 := of_decide_eq_true (by kernel_check_true)

private theorem move48356 : moveTest 48356 = true := by kernel_check_true
private theorem target48356 : target (flat 48356) = 16927 := of_decide_eq_true (by kernel_check_true)

private theorem move48357 : moveTest 48357 = true := by kernel_check_true
private theorem target48357 : target (flat 48357) = 16908 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 48350 ≤ a) (hi : a < 48358) :
    CheckedAddress a := by
  have choice : a = 48350 ∨ a = 48351 ∨ a = 48352 ∨ a = 48353 ∨ a = 48354 ∨ a = 48355 ∨ a = 48356 ∨ a = 48357 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48350]
    exact ⟨move48350, price16908⟩
  · unfold CheckedAddress
    rw [target48351]
    exact ⟨move48351, price16918⟩
  · unfold CheckedAddress
    rw [target48352]
    exact ⟨move48352, price16912⟩
  · unfold CheckedAddress
    rw [target48353]
    exact ⟨move48353, price16915⟩
  · unfold CheckedAddress
    rw [target48354]
    exact ⟨move48354, price16911⟩
  · unfold CheckedAddress
    rw [target48355]
    exact ⟨move48355, price16926⟩
  · unfold CheckedAddress
    rw [target48356]
    exact ⟨move48356, price16927⟩
  · unfold CheckedAddress
    rw [target48357]
    exact ⟨move48357, price16908⟩

end Levine.RankThreeLowCharts.Chart236
