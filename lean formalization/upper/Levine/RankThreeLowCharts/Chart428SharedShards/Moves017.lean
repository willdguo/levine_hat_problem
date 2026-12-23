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

private theorem move68131 : moveTest 68131 = true := by kernel_check_true
private theorem target68131 : target (flat 68131) = 24098 := of_decide_eq_true (by kernel_check_true)

private theorem move68132 : moveTest 68132 = true := by kernel_check_true
private theorem target68132 : target (flat 68132) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68133 : moveTest 68133 = true := by kernel_check_true
private theorem target68133 : target (flat 68133) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68134 : moveTest 68134 = true := by kernel_check_true
private theorem target68134 : target (flat 68134) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68135 : moveTest 68135 = true := by kernel_check_true
private theorem target68135 : target (flat 68135) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68136 : moveTest 68136 = true := by kernel_check_true
private theorem target68136 : target (flat 68136) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68137 : moveTest 68137 = true := by kernel_check_true
private theorem target68137 : target (flat 68137) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68138 : moveTest 68138 = true := by kernel_check_true
private theorem target68138 : target (flat 68138) = 24081 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 68131 ≤ a) (hi : a < 68139) :
    CheckedAddress a := by
  have choice : a = 68131 ∨ a = 68132 ∨ a = 68133 ∨ a = 68134 ∨ a = 68135 ∨ a = 68136 ∨ a = 68137 ∨ a = 68138 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68131]
    exact ⟨move68131, price24098⟩
  · unfold CheckedAddress
    rw [target68132]
    exact ⟨move68132, price24080⟩
  · unfold CheckedAddress
    rw [target68133]
    exact ⟨move68133, price24091⟩
  · unfold CheckedAddress
    rw [target68134]
    exact ⟨move68134, price24091⟩
  · unfold CheckedAddress
    rw [target68135]
    exact ⟨move68135, price24092⟩
  · unfold CheckedAddress
    rw [target68136]
    exact ⟨move68136, price24097⟩
  · unfold CheckedAddress
    rw [target68137]
    exact ⟨move68137, price24097⟩
  · unfold CheckedAddress
    rw [target68138]
    exact ⟨move68138, price24081⟩

end Levine.RankThreeLowCharts.Chart428
