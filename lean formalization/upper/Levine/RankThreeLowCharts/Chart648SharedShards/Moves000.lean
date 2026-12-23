import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89128 : moveTest 89128 = true := by kernel_check_true
private theorem target89128 : target (flat 89128) = 36383 := of_decide_eq_true (by kernel_check_true)

private theorem move89129 : moveTest 89129 = true := by kernel_check_true
private theorem target89129 : target (flat 89129) = 36399 := of_decide_eq_true (by kernel_check_true)

private theorem move89130 : moveTest 89130 = true := by kernel_check_true
private theorem target89130 : target (flat 89130) = 36404 := of_decide_eq_true (by kernel_check_true)

private theorem move89131 : moveTest 89131 = true := by kernel_check_true
private theorem target89131 : target (flat 89131) = 36392 := of_decide_eq_true (by kernel_check_true)

private theorem move89132 : moveTest 89132 = true := by kernel_check_true
private theorem target89132 : target (flat 89132) = 36383 := of_decide_eq_true (by kernel_check_true)

private theorem move89133 : moveTest 89133 = true := by kernel_check_true
private theorem target89133 : target (flat 89133) = 36399 := of_decide_eq_true (by kernel_check_true)

private theorem move89134 : moveTest 89134 = true := by kernel_check_true
private theorem target89134 : target (flat 89134) = 36404 := of_decide_eq_true (by kernel_check_true)

private theorem move89135 : moveTest 89135 = true := by kernel_check_true
private theorem target89135 : target (flat 89135) = 36392 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 89128 ≤ a) (hi : a < 89136) :
    CheckedAddress a := by
  have choice : a = 89128 ∨ a = 89129 ∨ a = 89130 ∨ a = 89131 ∨ a = 89132 ∨ a = 89133 ∨ a = 89134 ∨ a = 89135 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89128]
    exact ⟨move89128, price36383⟩
  · unfold CheckedAddress
    rw [target89129]
    exact ⟨move89129, price36399⟩
  · unfold CheckedAddress
    rw [target89130]
    exact ⟨move89130, price36404⟩
  · unfold CheckedAddress
    rw [target89131]
    exact ⟨move89131, price36392⟩
  · unfold CheckedAddress
    rw [target89132]
    exact ⟨move89132, price36383⟩
  · unfold CheckedAddress
    rw [target89133]
    exact ⟨move89133, price36399⟩
  · unfold CheckedAddress
    rw [target89134]
    exact ⟨move89134, price36404⟩
  · unfold CheckedAddress
    rw [target89135]
    exact ⟨move89135, price36392⟩

end Levine.RankThreeLowCharts.Chart648
