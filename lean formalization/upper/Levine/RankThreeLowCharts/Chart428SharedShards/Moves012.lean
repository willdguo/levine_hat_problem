import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68091 : moveTest 68091 = true := by kernel_check_true
private theorem target68091 : target (flat 68091) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68092 : moveTest 68092 = true := by kernel_check_true
private theorem target68092 : target (flat 68092) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68093 : moveTest 68093 = true := by kernel_check_true
private theorem target68093 : target (flat 68093) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68094 : moveTest 68094 = true := by kernel_check_true
private theorem target68094 : target (flat 68094) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68095 : moveTest 68095 = true := by kernel_check_true
private theorem target68095 : target (flat 68095) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68096 : moveTest 68096 = true := by kernel_check_true
private theorem target68096 : target (flat 68096) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68097 : moveTest 68097 = true := by kernel_check_true
private theorem target68097 : target (flat 68097) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68098 : moveTest 68098 = true := by kernel_check_true
private theorem target68098 : target (flat 68098) = 24090 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 68091 ≤ a) (hi : a < 68099) :
    CheckedAddress a := by
  have choice : a = 68091 ∨ a = 68092 ∨ a = 68093 ∨ a = 68094 ∨ a = 68095 ∨ a = 68096 ∨ a = 68097 ∨ a = 68098 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68091]
    exact ⟨move68091, price24087⟩
  · unfold CheckedAddress
    rw [target68092]
    exact ⟨move68092, price24087⟩
  · unfold CheckedAddress
    rw [target68093]
    exact ⟨move68093, price24097⟩
  · unfold CheckedAddress
    rw [target68094]
    exact ⟨move68094, price24097⟩
  · unfold CheckedAddress
    rw [target68095]
    exact ⟨move68095, price24100⟩
  · unfold CheckedAddress
    rw [target68096]
    exact ⟨move68096, price24079⟩
  · unfold CheckedAddress
    rw [target68097]
    exact ⟨move68097, price24090⟩
  · unfold CheckedAddress
    rw [target68098]
    exact ⟨move68098, price24090⟩

end Levine.RankThreeLowCharts.Chart428
