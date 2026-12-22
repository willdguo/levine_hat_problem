import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11094 : moveTest 11094 = true := by kernel_check_true
private theorem target11094 : target (flat 11094) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11095 : moveTest 11095 = true := by kernel_check_true
private theorem target11095 : target (flat 11095) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11096 : moveTest 11096 = true := by kernel_check_true
private theorem target11096 : target (flat 11096) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11097 : moveTest 11097 = true := by kernel_check_true
private theorem target11097 : target (flat 11097) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11098 : moveTest 11098 = true := by kernel_check_true
private theorem target11098 : target (flat 11098) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11099 : moveTest 11099 = true := by kernel_check_true
private theorem target11099 : target (flat 11099) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11100 : moveTest 11100 = true := by kernel_check_true
private theorem target11100 : target (flat 11100) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11101 : moveTest 11101 = true := by kernel_check_true
private theorem target11101 : target (flat 11101) = 1324 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 11094 ≤ a) (hi : a < 11102) :
    CheckedAddress a := by
  have choice : a = 11094 ∨ a = 11095 ∨ a = 11096 ∨ a = 11097 ∨ a = 11098 ∨ a = 11099 ∨ a = 11100 ∨ a = 11101 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11094]
    exact ⟨move11094, price1339⟩
  · unfold CheckedAddress
    rw [target11095]
    exact ⟨move11095, price1330⟩
  · unfold CheckedAddress
    rw [target11096]
    exact ⟨move11096, price1343⟩
  · unfold CheckedAddress
    rw [target11097]
    exact ⟨move11097, price1327⟩
  · unfold CheckedAddress
    rw [target11098]
    exact ⟨move11098, price1340⟩
  · unfold CheckedAddress
    rw [target11099]
    exact ⟨move11099, price1321⟩
  · unfold CheckedAddress
    rw [target11100]
    exact ⟨move11100, price1334⟩
  · unfold CheckedAddress
    rw [target11101]
    exact ⟨move11101, price1324⟩

end Levine.RankThreeLowCharts.Chart6
