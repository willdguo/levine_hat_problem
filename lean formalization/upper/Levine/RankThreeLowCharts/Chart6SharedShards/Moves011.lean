import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11142 : moveTest 11142 = true := by kernel_check_true
private theorem target11142 : target (flat 11142) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11143 : moveTest 11143 = true := by kernel_check_true
private theorem target11143 : target (flat 11143) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11144 : moveTest 11144 = true := by kernel_check_true
private theorem target11144 : target (flat 11144) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11145 : moveTest 11145 = true := by kernel_check_true
private theorem target11145 : target (flat 11145) = 1330 := of_decide_eq_true (by kernel_check_true)

private theorem move11146 : moveTest 11146 = true := by kernel_check_true
private theorem target11146 : target (flat 11146) = 1343 := of_decide_eq_true (by kernel_check_true)

private theorem move11147 : moveTest 11147 = true := by kernel_check_true
private theorem target11147 : target (flat 11147) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11148 : moveTest 11148 = true := by kernel_check_true
private theorem target11148 : target (flat 11148) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11149 : moveTest 11149 = true := by kernel_check_true
private theorem target11149 : target (flat 11149) = 1333 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 11142 ≤ a) (hi : a < 11150) :
    CheckedAddress a := by
  have choice : a = 11142 ∨ a = 11143 ∨ a = 11144 ∨ a = 11145 ∨ a = 11146 ∨ a = 11147 ∨ a = 11148 ∨ a = 11149 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11142]
    exact ⟨move11142, price1343⟩
  · unfold CheckedAddress
    rw [target11143]
    exact ⟨move11143, price1321⟩
  · unfold CheckedAddress
    rw [target11144]
    exact ⟨move11144, price1334⟩
  · unfold CheckedAddress
    rw [target11145]
    exact ⟨move11145, price1330⟩
  · unfold CheckedAddress
    rw [target11146]
    exact ⟨move11146, price1343⟩
  · unfold CheckedAddress
    rw [target11147]
    exact ⟨move11147, price1327⟩
  · unfold CheckedAddress
    rw [target11148]
    exact ⟨move11148, price1340⟩
  · unfold CheckedAddress
    rw [target11149]
    exact ⟨move11149, price1333⟩

end Levine.RankThreeLowCharts.Chart6
