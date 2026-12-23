import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48230 : moveTest 48230 = true := by kernel_check_true
private theorem target48230 : target (flat 48230) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48231 : moveTest 48231 = true := by kernel_check_true
private theorem target48231 : target (flat 48231) = 16929 := of_decide_eq_true (by kernel_check_true)

private theorem move48232 : moveTest 48232 = true := by kernel_check_true
private theorem target48232 : target (flat 48232) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48233 : moveTest 48233 = true := by kernel_check_true
private theorem target48233 : target (flat 48233) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48234 : moveTest 48234 = true := by kernel_check_true
private theorem target48234 : target (flat 48234) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48235 : moveTest 48235 = true := by kernel_check_true
private theorem target48235 : target (flat 48235) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48236 : moveTest 48236 = true := by kernel_check_true
private theorem target48236 : target (flat 48236) = 16924 := of_decide_eq_true (by kernel_check_true)

private theorem move48237 : moveTest 48237 = true := by kernel_check_true
private theorem target48237 : target (flat 48237) = 16909 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 48230 ≤ a) (hi : a < 48238) :
    CheckedAddress a := by
  have choice : a = 48230 ∨ a = 48231 ∨ a = 48232 ∨ a = 48233 ∨ a = 48234 ∨ a = 48235 ∨ a = 48236 ∨ a = 48237 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48230]
    exact ⟨move48230, price16904⟩
  · unfold CheckedAddress
    rw [target48231]
    exact ⟨move48231, price16929⟩
  · unfold CheckedAddress
    rw [target48232]
    exact ⟨move48232, price16922⟩
  · unfold CheckedAddress
    rw [target48233]
    exact ⟨move48233, price16925⟩
  · unfold CheckedAddress
    rw [target48234]
    exact ⟨move48234, price16919⟩
  · unfold CheckedAddress
    rw [target48235]
    exact ⟨move48235, price16924⟩
  · unfold CheckedAddress
    rw [target48236]
    exact ⟨move48236, price16924⟩
  · unfold CheckedAddress
    rw [target48237]
    exact ⟨move48237, price16909⟩

end Levine.RankThreeLowCharts.Chart236
