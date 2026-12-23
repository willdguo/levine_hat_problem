import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68123 : moveTest 68123 = true := by kernel_check_true
private theorem target68123 : target (flat 68123) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68124 : moveTest 68124 = true := by kernel_check_true
private theorem target68124 : target (flat 68124) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68125 : moveTest 68125 = true := by kernel_check_true
private theorem target68125 : target (flat 68125) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68126 : moveTest 68126 = true := by kernel_check_true
private theorem target68126 : target (flat 68126) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68127 : moveTest 68127 = true := by kernel_check_true
private theorem target68127 : target (flat 68127) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68128 : moveTest 68128 = true := by kernel_check_true
private theorem target68128 : target (flat 68128) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68129 : moveTest 68129 = true := by kernel_check_true
private theorem target68129 : target (flat 68129) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68130 : moveTest 68130 = true := by kernel_check_true
private theorem target68130 : target (flat 68130) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 68123 ≤ a) (hi : a < 68131) :
    CheckedAddress a := by
  have choice : a = 68123 ∨ a = 68124 ∨ a = 68125 ∨ a = 68126 ∨ a = 68127 ∨ a = 68128 ∨ a = 68129 ∨ a = 68130 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68123]
    exact ⟨move68123, price24090⟩
  · unfold CheckedAddress
    rw [target68124]
    exact ⟨move68124, price24090⟩
  · unfold CheckedAddress
    rw [target68125]
    exact ⟨move68125, price24099⟩
  · unfold CheckedAddress
    rw [target68126]
    exact ⟨move68126, price24099⟩
  · unfold CheckedAddress
    rw [target68127]
    exact ⟨move68127, price24097⟩
  · unfold CheckedAddress
    rw [target68128]
    exact ⟨move68128, price24097⟩
  · unfold CheckedAddress
    rw [target68129]
    exact ⟨move68129, price24081⟩
  · unfold CheckedAddress
    rw [target68130]
    exact ⟨move68130, price24098⟩

end Levine.RankThreeLowCharts.Chart428
