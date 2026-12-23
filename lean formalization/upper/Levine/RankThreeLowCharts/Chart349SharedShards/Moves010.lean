import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62294 : moveTest 62294 = true := by kernel_check_true
private theorem target62294 : target (flat 62294) = 21122 := of_decide_eq_true (by kernel_check_true)

private theorem move62295 : moveTest 62295 = true := by kernel_check_true
private theorem target62295 : target (flat 62295) = 21122 := of_decide_eq_true (by kernel_check_true)

private theorem move62296 : moveTest 62296 = true := by kernel_check_true
private theorem target62296 : target (flat 62296) = 21101 := of_decide_eq_true (by kernel_check_true)

private theorem move62297 : moveTest 62297 = true := by kernel_check_true
private theorem target62297 : target (flat 62297) = 21101 := of_decide_eq_true (by kernel_check_true)

private theorem move62298 : moveTest 62298 = true := by kernel_check_true
private theorem target62298 : target (flat 62298) = 21100 := of_decide_eq_true (by kernel_check_true)

private theorem move62299 : moveTest 62299 = true := by kernel_check_true
private theorem target62299 : target (flat 62299) = 21100 := of_decide_eq_true (by kernel_check_true)

private theorem move62300 : moveTest 62300 = true := by kernel_check_true
private theorem target62300 : target (flat 62300) = 21088 := of_decide_eq_true (by kernel_check_true)

private theorem move62301 : moveTest 62301 = true := by kernel_check_true
private theorem target62301 : target (flat 62301) = 21091 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 62294 ≤ a) (hi : a < 62302) :
    CheckedAddress a := by
  have choice : a = 62294 ∨ a = 62295 ∨ a = 62296 ∨ a = 62297 ∨ a = 62298 ∨ a = 62299 ∨ a = 62300 ∨ a = 62301 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62294]
    exact ⟨move62294, price21122⟩
  · unfold CheckedAddress
    rw [target62295]
    exact ⟨move62295, price21122⟩
  · unfold CheckedAddress
    rw [target62296]
    exact ⟨move62296, price21101⟩
  · unfold CheckedAddress
    rw [target62297]
    exact ⟨move62297, price21101⟩
  · unfold CheckedAddress
    rw [target62298]
    exact ⟨move62298, price21100⟩
  · unfold CheckedAddress
    rw [target62299]
    exact ⟨move62299, price21100⟩
  · unfold CheckedAddress
    rw [target62300]
    exact ⟨move62300, price21088⟩
  · unfold CheckedAddress
    rw [target62301]
    exact ⟨move62301, price21091⟩

end Levine.RankThreeLowCharts.Chart349
