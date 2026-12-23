import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57431 : moveTest 57431 = true := by kernel_check_true
private theorem target57431 : target (flat 57431) = 19025 := of_decide_eq_true (by kernel_check_true)

private theorem move57432 : moveTest 57432 = true := by kernel_check_true
private theorem target57432 : target (flat 57432) = 19015 := of_decide_eq_true (by kernel_check_true)

private theorem move57433 : moveTest 57433 = true := by kernel_check_true
private theorem target57433 : target (flat 57433) = 19025 := of_decide_eq_true (by kernel_check_true)

private theorem move57434 : moveTest 57434 = true := by kernel_check_true
private theorem target57434 : target (flat 57434) = 19028 := of_decide_eq_true (by kernel_check_true)

private theorem move57435 : moveTest 57435 = true := by kernel_check_true
private theorem target57435 : target (flat 57435) = 19028 := of_decide_eq_true (by kernel_check_true)

private theorem move57436 : moveTest 57436 = true := by kernel_check_true
private theorem target57436 : target (flat 57436) = 18999 := of_decide_eq_true (by kernel_check_true)

private theorem move57437 : moveTest 57437 = true := by kernel_check_true
private theorem target57437 : target (flat 57437) = 18997 := of_decide_eq_true (by kernel_check_true)

private theorem move57438 : moveTest 57438 = true := by kernel_check_true
private theorem target57438 : target (flat 57438) = 18999 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 57431 ≤ a) (hi : a < 57439) :
    CheckedAddress a := by
  have choice : a = 57431 ∨ a = 57432 ∨ a = 57433 ∨ a = 57434 ∨ a = 57435 ∨ a = 57436 ∨ a = 57437 ∨ a = 57438 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57431]
    exact ⟨move57431, price19025⟩
  · unfold CheckedAddress
    rw [target57432]
    exact ⟨move57432, price19015⟩
  · unfold CheckedAddress
    rw [target57433]
    exact ⟨move57433, price19025⟩
  · unfold CheckedAddress
    rw [target57434]
    exact ⟨move57434, price19028⟩
  · unfold CheckedAddress
    rw [target57435]
    exact ⟨move57435, price19028⟩
  · unfold CheckedAddress
    rw [target57436]
    exact ⟨move57436, price18999⟩
  · unfold CheckedAddress
    rw [target57437]
    exact ⟨move57437, price18997⟩
  · unfold CheckedAddress
    rw [target57438]
    exact ⟨move57438, price18999⟩

end Levine.RankThreeLowCharts.Chart285
