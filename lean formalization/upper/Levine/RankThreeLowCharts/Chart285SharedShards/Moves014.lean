import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57439 : moveTest 57439 = true := by kernel_check_true
private theorem target57439 : target (flat 57439) = 18997 := of_decide_eq_true (by kernel_check_true)

private theorem move57440 : moveTest 57440 = true := by kernel_check_true
private theorem target57440 : target (flat 57440) = 18995 := of_decide_eq_true (by kernel_check_true)

private theorem move57441 : moveTest 57441 = true := by kernel_check_true
private theorem target57441 : target (flat 57441) = 18995 := of_decide_eq_true (by kernel_check_true)

private theorem move57442 : moveTest 57442 = true := by kernel_check_true
private theorem target57442 : target (flat 57442) = 19003 := of_decide_eq_true (by kernel_check_true)

private theorem move57443 : moveTest 57443 = true := by kernel_check_true
private theorem target57443 : target (flat 57443) = 19003 := of_decide_eq_true (by kernel_check_true)

private theorem move57444 : moveTest 57444 = true := by kernel_check_true
private theorem target57444 : target (flat 57444) = 18991 := of_decide_eq_true (by kernel_check_true)

private theorem move57445 : moveTest 57445 = true := by kernel_check_true
private theorem target57445 : target (flat 57445) = 19020 := of_decide_eq_true (by kernel_check_true)

private theorem move57446 : moveTest 57446 = true := by kernel_check_true
private theorem target57446 : target (flat 57446) = 19028 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 57439 ≤ a) (hi : a < 57447) :
    CheckedAddress a := by
  have choice : a = 57439 ∨ a = 57440 ∨ a = 57441 ∨ a = 57442 ∨ a = 57443 ∨ a = 57444 ∨ a = 57445 ∨ a = 57446 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57439]
    exact ⟨move57439, price18997⟩
  · unfold CheckedAddress
    rw [target57440]
    exact ⟨move57440, price18995⟩
  · unfold CheckedAddress
    rw [target57441]
    exact ⟨move57441, price18995⟩
  · unfold CheckedAddress
    rw [target57442]
    exact ⟨move57442, price19003⟩
  · unfold CheckedAddress
    rw [target57443]
    exact ⟨move57443, price19003⟩
  · unfold CheckedAddress
    rw [target57444]
    exact ⟨move57444, price18991⟩
  · unfold CheckedAddress
    rw [target57445]
    exact ⟨move57445, price19020⟩
  · unfold CheckedAddress
    rw [target57446]
    exact ⟨move57446, price19028⟩

end Levine.RankThreeLowCharts.Chart285
