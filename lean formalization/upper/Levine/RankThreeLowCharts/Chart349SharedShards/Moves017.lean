import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62350 : moveTest 62350 = true := by kernel_check_true
private theorem target62350 : target (flat 62350) = 21111 := of_decide_eq_true (by kernel_check_true)

private theorem move62351 : moveTest 62351 = true := by kernel_check_true
private theorem target62351 : target (flat 62351) = 21111 := of_decide_eq_true (by kernel_check_true)

private theorem move62352 : moveTest 62352 = true := by kernel_check_true
private theorem target62352 : target (flat 62352) = 21100 := of_decide_eq_true (by kernel_check_true)

private theorem move62353 : moveTest 62353 = true := by kernel_check_true
private theorem target62353 : target (flat 62353) = 21100 := of_decide_eq_true (by kernel_check_true)

private theorem move62354 : moveTest 62354 = true := by kernel_check_true
private theorem target62354 : target (flat 62354) = 21089 := of_decide_eq_true (by kernel_check_true)

private theorem move62355 : moveTest 62355 = true := by kernel_check_true
private theorem target62355 : target (flat 62355) = 21089 := of_decide_eq_true (by kernel_check_true)

private theorem move62356 : moveTest 62356 = true := by kernel_check_true
private theorem target62356 : target (flat 62356) = 21091 := of_decide_eq_true (by kernel_check_true)

private theorem move62357 : moveTest 62357 = true := by kernel_check_true
private theorem target62357 : target (flat 62357) = 21091 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 62350 ≤ a) (hi : a < 62358) :
    CheckedAddress a := by
  have choice : a = 62350 ∨ a = 62351 ∨ a = 62352 ∨ a = 62353 ∨ a = 62354 ∨ a = 62355 ∨ a = 62356 ∨ a = 62357 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62350]
    exact ⟨move62350, price21111⟩
  · unfold CheckedAddress
    rw [target62351]
    exact ⟨move62351, price21111⟩
  · unfold CheckedAddress
    rw [target62352]
    exact ⟨move62352, price21100⟩
  · unfold CheckedAddress
    rw [target62353]
    exact ⟨move62353, price21100⟩
  · unfold CheckedAddress
    rw [target62354]
    exact ⟨move62354, price21089⟩
  · unfold CheckedAddress
    rw [target62355]
    exact ⟨move62355, price21089⟩
  · unfold CheckedAddress
    rw [target62356]
    exact ⟨move62356, price21091⟩
  · unfold CheckedAddress
    rw [target62357]
    exact ⟨move62357, price21091⟩

end Levine.RankThreeLowCharts.Chart349
