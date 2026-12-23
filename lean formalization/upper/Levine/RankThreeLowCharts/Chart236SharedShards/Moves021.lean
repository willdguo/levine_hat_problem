import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48326 : moveTest 48326 = true := by kernel_check_true
private theorem target48326 : target (flat 48326) = 16912 := of_decide_eq_true (by kernel_check_true)

private theorem move48327 : moveTest 48327 = true := by kernel_check_true
private theorem target48327 : target (flat 48327) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48328 : moveTest 48328 = true := by kernel_check_true
private theorem target48328 : target (flat 48328) = 16911 := of_decide_eq_true (by kernel_check_true)

private theorem move48329 : moveTest 48329 = true := by kernel_check_true
private theorem target48329 : target (flat 48329) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48330 : moveTest 48330 = true := by kernel_check_true
private theorem target48330 : target (flat 48330) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48331 : moveTest 48331 = true := by kernel_check_true
private theorem target48331 : target (flat 48331) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48332 : moveTest 48332 = true := by kernel_check_true
private theorem target48332 : target (flat 48332) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48333 : moveTest 48333 = true := by kernel_check_true
private theorem target48333 : target (flat 48333) = 16926 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 48326 ≤ a) (hi : a < 48334) :
    CheckedAddress a := by
  have choice : a = 48326 ∨ a = 48327 ∨ a = 48328 ∨ a = 48329 ∨ a = 48330 ∨ a = 48331 ∨ a = 48332 ∨ a = 48333 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48326]
    exact ⟨move48326, price16912⟩
  · unfold CheckedAddress
    rw [target48327]
    exact ⟨move48327, price16918⟩
  · unfold CheckedAddress
    rw [target48328]
    exact ⟨move48328, price16911⟩
  · unfold CheckedAddress
    rw [target48329]
    exact ⟨move48329, price16915⟩
  · unfold CheckedAddress
    rw [target48330]
    exact ⟨move48330, price16908⟩
  · unfold CheckedAddress
    rw [target48331]
    exact ⟨move48331, price16921⟩
  · unfold CheckedAddress
    rw [target48332]
    exact ⟨move48332, price16915⟩
  · unfold CheckedAddress
    rw [target48333]
    exact ⟨move48333, price16926⟩

end Levine.RankThreeLowCharts.Chart236
