import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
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

private theorem move11062 : moveTest 11062 = true := by kernel_check_true
private theorem target11062 : target (flat 11062) = 1336 := of_decide_eq_true (by kernel_check_true)

private theorem move11063 : moveTest 11063 = true := by kernel_check_true
private theorem target11063 : target (flat 11063) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11064 : moveTest 11064 = true := by kernel_check_true
private theorem target11064 : target (flat 11064) = 1328 := of_decide_eq_true (by kernel_check_true)

private theorem move11065 : moveTest 11065 = true := by kernel_check_true
private theorem target11065 : target (flat 11065) = 1341 := of_decide_eq_true (by kernel_check_true)

private theorem move11066 : moveTest 11066 = true := by kernel_check_true
private theorem target11066 : target (flat 11066) = 1332 := of_decide_eq_true (by kernel_check_true)

private theorem move11067 : moveTest 11067 = true := by kernel_check_true
private theorem target11067 : target (flat 11067) = 1345 := of_decide_eq_true (by kernel_check_true)

private theorem move11068 : moveTest 11068 = true := by kernel_check_true
private theorem target11068 : target (flat 11068) = 1323 := of_decide_eq_true (by kernel_check_true)

private theorem move11069 : moveTest 11069 = true := by kernel_check_true
private theorem target11069 : target (flat 11069) = 1336 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 11062 ≤ a) (hi : a < 11070) :
    CheckedAddress a := by
  have choice : a = 11062 ∨ a = 11063 ∨ a = 11064 ∨ a = 11065 ∨ a = 11066 ∨ a = 11067 ∨ a = 11068 ∨ a = 11069 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11062]
    exact ⟨move11062, price1336⟩
  · unfold CheckedAddress
    rw [target11063]
    exact ⟨move11063, price1333⟩
  · unfold CheckedAddress
    rw [target11064]
    exact ⟨move11064, price1328⟩
  · unfold CheckedAddress
    rw [target11065]
    exact ⟨move11065, price1341⟩
  · unfold CheckedAddress
    rw [target11066]
    exact ⟨move11066, price1332⟩
  · unfold CheckedAddress
    rw [target11067]
    exact ⟨move11067, price1345⟩
  · unfold CheckedAddress
    rw [target11068]
    exact ⟨move11068, price1323⟩
  · unfold CheckedAddress
    rw [target11069]
    exact ⟨move11069, price1336⟩

end Levine.RankThreeLowCharts.Chart6
