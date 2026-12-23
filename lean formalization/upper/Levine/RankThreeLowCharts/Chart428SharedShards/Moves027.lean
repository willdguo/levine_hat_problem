import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68211 : moveTest 68211 = true := by kernel_check_true
private theorem target68211 : target (flat 68211) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68212 : moveTest 68212 = true := by kernel_check_true
private theorem target68212 : target (flat 68212) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68213 : moveTest 68213 = true := by kernel_check_true
private theorem target68213 : target (flat 68213) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68214 : moveTest 68214 = true := by kernel_check_true
private theorem target68214 : target (flat 68214) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68215 : moveTest 68215 = true := by kernel_check_true
private theorem target68215 : target (flat 68215) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68216 : moveTest 68216 = true := by kernel_check_true
private theorem target68216 : target (flat 68216) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68217 : moveTest 68217 = true := by kernel_check_true
private theorem target68217 : target (flat 68217) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68218 : moveTest 68218 = true := by kernel_check_true
private theorem target68218 : target (flat 68218) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 68211 ≤ a) (hi : a < 68219) :
    CheckedAddress a := by
  have choice : a = 68211 ∨ a = 68212 ∨ a = 68213 ∨ a = 68214 ∨ a = 68215 ∨ a = 68216 ∨ a = 68217 ∨ a = 68218 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68211]
    exact ⟨move68211, price24100⟩
  · unfold CheckedAddress
    rw [target68212]
    exact ⟨move68212, price24082⟩
  · unfold CheckedAddress
    rw [target68213]
    exact ⟨move68213, price24099⟩
  · unfold CheckedAddress
    rw [target68214]
    exact ⟨move68214, price24099⟩
  · unfold CheckedAddress
    rw [target68215]
    exact ⟨move68215, price24097⟩
  · unfold CheckedAddress
    rw [target68216]
    exact ⟨move68216, price24097⟩
  · unfold CheckedAddress
    rw [target68217]
    exact ⟨move68217, price24081⟩
  · unfold CheckedAddress
    rw [target68218]
    exact ⟨move68218, price24098⟩

end Levine.RankThreeLowCharts.Chart428
