import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48342 : moveTest 48342 = true := by kernel_check_true
private theorem target48342 : target (flat 48342) = 16927 := of_decide_eq_true (by kernel_check_true)

private theorem move48343 : moveTest 48343 = true := by kernel_check_true
private theorem target48343 : target (flat 48343) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48344 : moveTest 48344 = true := by kernel_check_true
private theorem target48344 : target (flat 48344) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48345 : moveTest 48345 = true := by kernel_check_true
private theorem target48345 : target (flat 48345) = 16911 := of_decide_eq_true (by kernel_check_true)

private theorem move48346 : moveTest 48346 = true := by kernel_check_true
private theorem target48346 : target (flat 48346) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48347 : moveTest 48347 = true := by kernel_check_true
private theorem target48347 : target (flat 48347) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48348 : moveTest 48348 = true := by kernel_check_true
private theorem target48348 : target (flat 48348) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48349 : moveTest 48349 = true := by kernel_check_true
private theorem target48349 : target (flat 48349) = 16907 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 48342 ≤ a) (hi : a < 48350) :
    CheckedAddress a := by
  have choice : a = 48342 ∨ a = 48343 ∨ a = 48344 ∨ a = 48345 ∨ a = 48346 ∨ a = 48347 ∨ a = 48348 ∨ a = 48349 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48342]
    exact ⟨move48342, price16927⟩
  · unfold CheckedAddress
    rw [target48343]
    exact ⟨move48343, price16915⟩
  · unfold CheckedAddress
    rw [target48344]
    exact ⟨move48344, price16915⟩
  · unfold CheckedAddress
    rw [target48345]
    exact ⟨move48345, price16911⟩
  · unfold CheckedAddress
    rw [target48346]
    exact ⟨move48346, price16908⟩
  · unfold CheckedAddress
    rw [target48347]
    exact ⟨move48347, price16921⟩
  · unfold CheckedAddress
    rw [target48348]
    exact ⟨move48348, price16915⟩
  · unfold CheckedAddress
    rw [target48349]
    exact ⟨move48349, price16907⟩

end Levine.RankThreeLowCharts.Chart236
