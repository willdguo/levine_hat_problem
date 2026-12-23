import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77225 : moveTest 77225 = true := by kernel_check_true
private theorem target77225 : target (flat 77225) = 29428 := of_decide_eq_true (by kernel_check_true)

private theorem move77226 : moveTest 77226 = true := by kernel_check_true
private theorem target77226 : target (flat 77226) = 29473 := of_decide_eq_true (by kernel_check_true)

private theorem move77227 : moveTest 77227 = true := by kernel_check_true
private theorem target77227 : target (flat 77227) = 29464 := of_decide_eq_true (by kernel_check_true)

private theorem move77228 : moveTest 77228 = true := by kernel_check_true
private theorem target77228 : target (flat 77228) = 29462 := of_decide_eq_true (by kernel_check_true)

private theorem move77229 : moveTest 77229 = true := by kernel_check_true
private theorem target77229 : target (flat 77229) = 29467 := of_decide_eq_true (by kernel_check_true)

private theorem move77230 : moveTest 77230 = true := by kernel_check_true
private theorem target77230 : target (flat 77230) = 29429 := of_decide_eq_true (by kernel_check_true)

private theorem move77231 : moveTest 77231 = true := by kernel_check_true
private theorem target77231 : target (flat 77231) = 29465 := of_decide_eq_true (by kernel_check_true)

private theorem move77232 : moveTest 77232 = true := by kernel_check_true
private theorem target77232 : target (flat 77232) = 29468 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 77225 ≤ a) (hi : a < 77233) :
    CheckedAddress a := by
  have choice : a = 77225 ∨ a = 77226 ∨ a = 77227 ∨ a = 77228 ∨ a = 77229 ∨ a = 77230 ∨ a = 77231 ∨ a = 77232 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77225]
    exact ⟨move77225, price29428⟩
  · unfold CheckedAddress
    rw [target77226]
    exact ⟨move77226, price29473⟩
  · unfold CheckedAddress
    rw [target77227]
    exact ⟨move77227, price29464⟩
  · unfold CheckedAddress
    rw [target77228]
    exact ⟨move77228, price29462⟩
  · unfold CheckedAddress
    rw [target77229]
    exact ⟨move77229, price29467⟩
  · unfold CheckedAddress
    rw [target77230]
    exact ⟨move77230, price29429⟩
  · unfold CheckedAddress
    rw [target77231]
    exact ⟨move77231, price29465⟩
  · unfold CheckedAddress
    rw [target77232]
    exact ⟨move77232, price29468⟩

end Levine.RankThreeLowCharts.Chart481
