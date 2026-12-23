import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89248 : moveTest 89248 = true := by kernel_check_true
private theorem target89248 : target (flat 89248) = 36417 := of_decide_eq_true (by kernel_check_true)

private theorem move89249 : moveTest 89249 = true := by kernel_check_true
private theorem target89249 : target (flat 89249) = 36388 := of_decide_eq_true (by kernel_check_true)

private theorem move89250 : moveTest 89250 = true := by kernel_check_true
private theorem target89250 : target (flat 89250) = 36407 := of_decide_eq_true (by kernel_check_true)

private theorem move89251 : moveTest 89251 = true := by kernel_check_true
private theorem target89251 : target (flat 89251) = 36414 := of_decide_eq_true (by kernel_check_true)

private theorem move89252 : moveTest 89252 = true := by kernel_check_true
private theorem target89252 : target (flat 89252) = 36417 := of_decide_eq_true (by kernel_check_true)

private theorem move89253 : moveTest 89253 = true := by kernel_check_true
private theorem target89253 : target (flat 89253) = 36395 := of_decide_eq_true (by kernel_check_true)

private theorem move89254 : moveTest 89254 = true := by kernel_check_true
private theorem target89254 : target (flat 89254) = 36383 := of_decide_eq_true (by kernel_check_true)

private theorem move89255 : moveTest 89255 = true := by kernel_check_true
private theorem target89255 : target (flat 89255) = 36387 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 89248 ≤ a) (hi : a < 89256) :
    CheckedAddress a := by
  have choice : a = 89248 ∨ a = 89249 ∨ a = 89250 ∨ a = 89251 ∨ a = 89252 ∨ a = 89253 ∨ a = 89254 ∨ a = 89255 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89248]
    exact ⟨move89248, price36417⟩
  · unfold CheckedAddress
    rw [target89249]
    exact ⟨move89249, price36388⟩
  · unfold CheckedAddress
    rw [target89250]
    exact ⟨move89250, price36407⟩
  · unfold CheckedAddress
    rw [target89251]
    exact ⟨move89251, price36414⟩
  · unfold CheckedAddress
    rw [target89252]
    exact ⟨move89252, price36417⟩
  · unfold CheckedAddress
    rw [target89253]
    exact ⟨move89253, price36395⟩
  · unfold CheckedAddress
    rw [target89254]
    exact ⟨move89254, price36383⟩
  · unfold CheckedAddress
    rw [target89255]
    exact ⟨move89255, price36387⟩

end Levine.RankThreeLowCharts.Chart648
