import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11206 : moveTest 11206 = true := by kernel_check_true
private theorem target11206 : target (flat 11206) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11207 : moveTest 11207 = true := by kernel_check_true
private theorem target11207 : target (flat 11207) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11208 : moveTest 11208 = true := by kernel_check_true
private theorem target11208 : target (flat 11208) = 1323 := of_decide_eq_true (by kernel_check_true)

private theorem move11209 : moveTest 11209 = true := by kernel_check_true
private theorem target11209 : target (flat 11209) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11210 : moveTest 11210 = true := by kernel_check_true
private theorem target11210 : target (flat 11210) = 1320 := of_decide_eq_true (by kernel_check_true)

private theorem move11211 : moveTest 11211 = true := by kernel_check_true
private theorem target11211 : target (flat 11211) = 1325 := of_decide_eq_true (by kernel_check_true)

private theorem move11212 : moveTest 11212 = true := by kernel_check_true
private theorem target11212 : target (flat 11212) = 1338 := of_decide_eq_true (by kernel_check_true)

private theorem move11213 : moveTest 11213 = true := by kernel_check_true
private theorem target11213 : target (flat 11213) = 1326 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 11206 ≤ a) (hi : a < 11214) :
    CheckedAddress a := by
  have choice : a = 11206 ∨ a = 11207 ∨ a = 11208 ∨ a = 11209 ∨ a = 11210 ∨ a = 11211 ∨ a = 11212 ∨ a = 11213 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11206]
    exact ⟨move11206, price1336⟩
  · unfold CheckedAddress
    rw [target11207]
    exact ⟨move11207, price1333⟩
  · unfold CheckedAddress
    rw [target11208]
    exact ⟨move11208, price1323⟩
  · unfold CheckedAddress
    rw [target11209]
    exact ⟨move11209, price1336⟩
  · unfold CheckedAddress
    rw [target11210]
    exact ⟨move11210, price1320⟩
  · unfold CheckedAddress
    rw [target11211]
    exact ⟨move11211, price1325⟩
  · unfold CheckedAddress
    rw [target11212]
    exact ⟨move11212, price1338⟩
  · unfold CheckedAddress
    rw [target11213]
    exact ⟨move11213, price1326⟩

end Levine.RankThreeLowCharts.Chart6
