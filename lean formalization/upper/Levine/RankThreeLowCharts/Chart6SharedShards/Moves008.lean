import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11118 : moveTest 11118 = true := by kernel_check_true
private theorem target11118 : target (flat 11118) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11119 : moveTest 11119 = true := by kernel_check_true
private theorem target11119 : target (flat 11119) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11120 : moveTest 11120 = true := by kernel_check_true
private theorem target11120 : target (flat 11120) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11121 : moveTest 11121 = true := by kernel_check_true
private theorem target11121 : target (flat 11121) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11122 : moveTest 11122 = true := by kernel_check_true
private theorem target11122 : target (flat 11122) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11123 : moveTest 11123 = true := by kernel_check_true
private theorem target11123 : target (flat 11123) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11124 : moveTest 11124 = true := by kernel_check_true
private theorem target11124 : target (flat 11124) = 1322 := of_decide_eq_true (by kernel_check_true)

private theorem move11125 : moveTest 11125 = true := by kernel_check_true
private theorem target11125 : target (flat 11125) = 1335 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 11118 ≤ a) (hi : a < 11126) :
    CheckedAddress a := by
  have choice : a = 11118 ∨ a = 11119 ∨ a = 11120 ∨ a = 11121 ∨ a = 11122 ∨ a = 11123 ∨ a = 11124 ∨ a = 11125 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11118]
    exact ⟨move11118, price1321⟩
  · unfold CheckedAddress
    rw [target11119]
    exact ⟨move11119, price1334⟩
  · unfold CheckedAddress
    rw [target11120]
    exact ⟨move11120, price1329⟩
  · unfold CheckedAddress
    rw [target11121]
    exact ⟨move11121, price1342⟩
  · unfold CheckedAddress
    rw [target11122]
    exact ⟨move11122, price1332⟩
  · unfold CheckedAddress
    rw [target11123]
    exact ⟨move11123, price1345⟩
  · unfold CheckedAddress
    rw [target11124]
    exact ⟨move11124, price1322⟩
  · unfold CheckedAddress
    rw [target11125]
    exact ⟨move11125, price1335⟩

end Levine.RankThreeLowCharts.Chart6
