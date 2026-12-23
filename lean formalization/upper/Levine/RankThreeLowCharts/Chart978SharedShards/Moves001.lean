import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102502 : moveTest 102502 = true := by kernel_check_true
private theorem target102502 : target (flat 102502) = 44267 := of_decide_eq_true (by kernel_check_true)

private theorem move102503 : moveTest 102503 = true := by kernel_check_true
private theorem target102503 : target (flat 102503) = 44297 := of_decide_eq_true (by kernel_check_true)

private theorem move102504 : moveTest 102504 = true := by kernel_check_true
private theorem target102504 : target (flat 102504) = 44259 := of_decide_eq_true (by kernel_check_true)

private theorem move102505 : moveTest 102505 = true := by kernel_check_true
private theorem target102505 : target (flat 102505) = 44257 := of_decide_eq_true (by kernel_check_true)

private theorem move102506 : moveTest 102506 = true := by kernel_check_true
private theorem target102506 : target (flat 102506) = 44293 := of_decide_eq_true (by kernel_check_true)

private theorem move102507 : moveTest 102507 = true := by kernel_check_true
private theorem target102507 : target (flat 102507) = 44265 := of_decide_eq_true (by kernel_check_true)

private theorem move102508 : moveTest 102508 = true := by kernel_check_true
private theorem target102508 : target (flat 102508) = 44295 := of_decide_eq_true (by kernel_check_true)

private theorem move102509 : moveTest 102509 = true := by kernel_check_true
private theorem target102509 : target (flat 102509) = 44288 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 102502 ≤ a) (hi : a < 102510) :
    CheckedAddress a := by
  have choice : a = 102502 ∨ a = 102503 ∨ a = 102504 ∨ a = 102505 ∨ a = 102506 ∨ a = 102507 ∨ a = 102508 ∨ a = 102509 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102502]
    exact ⟨move102502, price44267⟩
  · unfold CheckedAddress
    rw [target102503]
    exact ⟨move102503, price44297⟩
  · unfold CheckedAddress
    rw [target102504]
    exact ⟨move102504, price44259⟩
  · unfold CheckedAddress
    rw [target102505]
    exact ⟨move102505, price44257⟩
  · unfold CheckedAddress
    rw [target102506]
    exact ⟨move102506, price44293⟩
  · unfold CheckedAddress
    rw [target102507]
    exact ⟨move102507, price44265⟩
  · unfold CheckedAddress
    rw [target102508]
    exact ⟨move102508, price44295⟩
  · unfold CheckedAddress
    rw [target102509]
    exact ⟨move102509, price44288⟩

end Levine.RankThreeLowCharts.Chart978
