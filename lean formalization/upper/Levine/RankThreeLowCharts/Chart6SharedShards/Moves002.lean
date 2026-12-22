import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11070 : moveTest 11070 = true := by kernel_check_true
private theorem target11070 : target (flat 11070) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11071 : moveTest 11071 = true := by kernel_check_true
private theorem target11071 : target (flat 11071) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11072 : moveTest 11072 = true := by kernel_check_true
private theorem target11072 : target (flat 11072) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11073 : moveTest 11073 = true := by kernel_check_true
private theorem target11073 : target (flat 11073) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11074 : moveTest 11074 = true := by kernel_check_true
private theorem target11074 : target (flat 11074) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11075 : moveTest 11075 = true := by kernel_check_true
private theorem target11075 : target (flat 11075) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11076 : moveTest 11076 = true := by kernel_check_true
private theorem target11076 : target (flat 11076) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11077 : moveTest 11077 = true := by kernel_check_true
private theorem target11077 : target (flat 11077) = 1344 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 11070 ≤ a) (hi : a < 11078) :
    CheckedAddress a := by
  have choice : a = 11070 ∨ a = 11071 ∨ a = 11072 ∨ a = 11073 ∨ a = 11074 ∨ a = 11075 ∨ a = 11076 ∨ a = 11077 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11070]
    exact ⟨move11070, price1328⟩
  · unfold CheckedAddress
    rw [target11071]
    exact ⟨move11071, price1341⟩
  · unfold CheckedAddress
    rw [target11072]
    exact ⟨move11072, price1332⟩
  · unfold CheckedAddress
    rw [target11073]
    exact ⟨move11073, price1345⟩
  · unfold CheckedAddress
    rw [target11074]
    exact ⟨move11074, price1324⟩
  · unfold CheckedAddress
    rw [target11075]
    exact ⟨move11075, price1337⟩
  · unfold CheckedAddress
    rw [target11076]
    exact ⟨move11076, price1331⟩
  · unfold CheckedAddress
    rw [target11077]
    exact ⟨move11077, price1344⟩

end Levine.RankThreeLowCharts.Chart6
