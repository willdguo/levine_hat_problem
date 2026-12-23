import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68155 : moveTest 68155 = true := by kernel_check_true
private theorem target68155 : target (flat 68155) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68156 : moveTest 68156 = true := by kernel_check_true
private theorem target68156 : target (flat 68156) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68157 : moveTest 68157 = true := by kernel_check_true
private theorem target68157 : target (flat 68157) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68158 : moveTest 68158 = true := by kernel_check_true
private theorem target68158 : target (flat 68158) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68159 : moveTest 68159 = true := by kernel_check_true
private theorem target68159 : target (flat 68159) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68160 : moveTest 68160 = true := by kernel_check_true
private theorem target68160 : target (flat 68160) = 24081 := of_decide_eq_true (by kernel_check_true)

private theorem move68161 : moveTest 68161 = true := by kernel_check_true
private theorem target68161 : target (flat 68161) = 24099 := of_decide_eq_true (by kernel_check_true)

private theorem move68162 : moveTest 68162 = true := by kernel_check_true
private theorem target68162 : target (flat 68162) = 24098 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 68155 ≤ a) (hi : a < 68163) :
    CheckedAddress a := by
  have choice : a = 68155 ∨ a = 68156 ∨ a = 68157 ∨ a = 68158 ∨ a = 68159 ∨ a = 68160 ∨ a = 68161 ∨ a = 68162 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68155]
    exact ⟨move68155, price24091⟩
  · unfold CheckedAddress
    rw [target68156]
    exact ⟨move68156, price24091⟩
  · unfold CheckedAddress
    rw [target68157]
    exact ⟨move68157, price24092⟩
  · unfold CheckedAddress
    rw [target68158]
    exact ⟨move68158, price24097⟩
  · unfold CheckedAddress
    rw [target68159]
    exact ⟨move68159, price24097⟩
  · unfold CheckedAddress
    rw [target68160]
    exact ⟨move68160, price24081⟩
  · unfold CheckedAddress
    rw [target68161]
    exact ⟨move68161, price24099⟩
  · unfold CheckedAddress
    rw [target68162]
    exact ⟨move68162, price24098⟩

end Levine.RankThreeLowCharts.Chart428
