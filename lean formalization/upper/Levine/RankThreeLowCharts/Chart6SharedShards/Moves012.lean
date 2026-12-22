import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11150 : moveTest 11150 = true := by kernel_check_true
private theorem target11150 : target (flat 11150) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11151 : moveTest 11151 = true := by kernel_check_true
private theorem target11151 : target (flat 11151) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11152 : moveTest 11152 = true := by kernel_check_true
private theorem target11152 : target (flat 11152) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11153 : moveTest 11153 = true := by kernel_check_true
private theorem target11153 : target (flat 11153) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11154 : moveTest 11154 = true := by kernel_check_true
private theorem target11154 : target (flat 11154) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11155 : moveTest 11155 = true := by kernel_check_true
private theorem target11155 : target (flat 11155) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11156 : moveTest 11156 = true := by kernel_check_true
private theorem target11156 : target (flat 11156) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11157 : moveTest 11157 = true := by kernel_check_true
private theorem target11157 : target (flat 11157) = 1340 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 11150 ≤ a) (hi : a < 11158) :
    CheckedAddress a := by
  have choice : a = 11150 ∨ a = 11151 ∨ a = 11152 ∨ a = 11153 ∨ a = 11154 ∨ a = 11155 ∨ a = 11156 ∨ a = 11157 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11150]
    exact ⟨move11150, price1321⟩
  · unfold CheckedAddress
    rw [target11151]
    exact ⟨move11151, price1334⟩
  · unfold CheckedAddress
    rw [target11152]
    exact ⟨move11152, price1324⟩
  · unfold CheckedAddress
    rw [target11153]
    exact ⟨move11153, price1337⟩
  · unfold CheckedAddress
    rw [target11154]
    exact ⟨move11154, price1331⟩
  · unfold CheckedAddress
    rw [target11155]
    exact ⟨move11155, price1344⟩
  · unfold CheckedAddress
    rw [target11156]
    exact ⟨move11156, price1327⟩
  · unfold CheckedAddress
    rw [target11157]
    exact ⟨move11157, price1340⟩

end Levine.RankThreeLowCharts.Chart6
