import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11214 : moveTest 11214 = true := by kernel_check_true
private theorem target11214 : target (flat 11214) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11215 : moveTest 11215 = true := by kernel_check_true
private theorem target11215 : target (flat 11215) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11216 : moveTest 11216 = true := by kernel_check_true
private theorem target11216 : target (flat 11216) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11217 : moveTest 11217 = true := by kernel_check_true
private theorem target11217 : target (flat 11217) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11218 : moveTest 11218 = true := by kernel_check_true
private theorem target11218 : target (flat 11218) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11219 : moveTest 11219 = true := by kernel_check_true
private theorem target11219 : target (flat 11219) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11220 : moveTest 11220 = true := by kernel_check_true
private theorem target11220 : target (flat 11220) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11221 : moveTest 11221 = true := by kernel_check_true
private theorem target11221 : target (flat 11221) = 1334 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 11214 ≤ a) (hi : a < 11222) :
    CheckedAddress a := by
  have choice : a = 11214 ∨ a = 11215 ∨ a = 11216 ∨ a = 11217 ∨ a = 11218 ∨ a = 11219 ∨ a = 11220 ∨ a = 11221 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11214]
    exact ⟨move11214, price1339⟩
  · unfold CheckedAddress
    rw [target11215]
    exact ⟨move11215, price1321⟩
  · unfold CheckedAddress
    rw [target11216]
    exact ⟨move11216, price1334⟩
  · unfold CheckedAddress
    rw [target11217]
    exact ⟨move11217, price1326⟩
  · unfold CheckedAddress
    rw [target11218]
    exact ⟨move11218, price1339⟩
  · unfold CheckedAddress
    rw [target11219]
    exact ⟨move11219, price1333⟩
  · unfold CheckedAddress
    rw [target11220]
    exact ⟨move11220, price1321⟩
  · unfold CheckedAddress
    rw [target11221]
    exact ⟨move11221, price1334⟩

end Levine.RankThreeLowCharts.Chart6
