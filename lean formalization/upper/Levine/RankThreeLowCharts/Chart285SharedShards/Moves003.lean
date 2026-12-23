import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57351 : moveTest 57351 = true := by kernel_check_true
private theorem target57351 : target (flat 57351) = 18998 := of_decide_eq_true (by kernel_check_true)

private theorem move57352 : moveTest 57352 = true := by kernel_check_true
private theorem target57352 : target (flat 57352) = 18994 := of_decide_eq_true (by kernel_check_true)

private theorem move57353 : moveTest 57353 = true := by kernel_check_true
private theorem target57353 : target (flat 57353) = 18998 := of_decide_eq_true (by kernel_check_true)

private theorem move57354 : moveTest 57354 = true := by kernel_check_true
private theorem target57354 : target (flat 57354) = 19002 := of_decide_eq_true (by kernel_check_true)

private theorem move57355 : moveTest 57355 = true := by kernel_check_true
private theorem target57355 : target (flat 57355) = 18990 := of_decide_eq_true (by kernel_check_true)

private theorem move57356 : moveTest 57356 = true := by kernel_check_true
private theorem target57356 : target (flat 57356) = 19000 := of_decide_eq_true (by kernel_check_true)

private theorem move57357 : moveTest 57357 = true := by kernel_check_true
private theorem target57357 : target (flat 57357) = 19004 := of_decide_eq_true (by kernel_check_true)

private theorem move57358 : moveTest 57358 = true := by kernel_check_true
private theorem target57358 : target (flat 57358) = 18996 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 57351 ≤ a) (hi : a < 57359) :
    CheckedAddress a := by
  have choice : a = 57351 ∨ a = 57352 ∨ a = 57353 ∨ a = 57354 ∨ a = 57355 ∨ a = 57356 ∨ a = 57357 ∨ a = 57358 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57351]
    exact ⟨move57351, price18998⟩
  · unfold CheckedAddress
    rw [target57352]
    exact ⟨move57352, price18994⟩
  · unfold CheckedAddress
    rw [target57353]
    exact ⟨move57353, price18998⟩
  · unfold CheckedAddress
    rw [target57354]
    exact ⟨move57354, price19002⟩
  · unfold CheckedAddress
    rw [target57355]
    exact ⟨move57355, price18990⟩
  · unfold CheckedAddress
    rw [target57356]
    exact ⟨move57356, price19000⟩
  · unfold CheckedAddress
    rw [target57357]
    exact ⟨move57357, price19004⟩
  · unfold CheckedAddress
    rw [target57358]
    exact ⟨move57358, price18996⟩

end Levine.RankThreeLowCharts.Chart285
