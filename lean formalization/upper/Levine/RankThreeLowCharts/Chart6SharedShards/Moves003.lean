import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11078 : moveTest 11078 = true := by kernel_check_true
private theorem target11078 : target (flat 11078) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11079 : moveTest 11079 = true := by kernel_check_true
private theorem target11079 : target (flat 11079) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11080 : moveTest 11080 = true := by kernel_check_true
private theorem target11080 : target (flat 11080) = 1320 := of_decide_eq_true (by kernel_check_true)

private theorem move11081 : moveTest 11081 = true := by kernel_check_true
private theorem target11081 : target (flat 11081) = 1325 := of_decide_eq_true (by kernel_check_true)

private theorem move11082 : moveTest 11082 = true := by kernel_check_true
private theorem target11082 : target (flat 11082) = 1338 := of_decide_eq_true (by kernel_check_true)

private theorem move11083 : moveTest 11083 = true := by kernel_check_true
private theorem target11083 : target (flat 11083) = 1329 := of_decide_eq_true (by kernel_check_true)

private theorem move11084 : moveTest 11084 = true := by kernel_check_true
private theorem target11084 : target (flat 11084) = 1342 := of_decide_eq_true (by kernel_check_true)

private theorem move11085 : moveTest 11085 = true := by kernel_check_true
private theorem target11085 : target (flat 11085) = 1322 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 11078 ≤ a) (hi : a < 11086) :
    CheckedAddress a := by
  have choice : a = 11078 ∨ a = 11079 ∨ a = 11080 ∨ a = 11081 ∨ a = 11082 ∨ a = 11083 ∨ a = 11084 ∨ a = 11085 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11078]
    exact ⟨move11078, price1324⟩
  · unfold CheckedAddress
    rw [target11079]
    exact ⟨move11079, price1337⟩
  · unfold CheckedAddress
    rw [target11080]
    exact ⟨move11080, price1320⟩
  · unfold CheckedAddress
    rw [target11081]
    exact ⟨move11081, price1325⟩
  · unfold CheckedAddress
    rw [target11082]
    exact ⟨move11082, price1338⟩
  · unfold CheckedAddress
    rw [target11083]
    exact ⟨move11083, price1329⟩
  · unfold CheckedAddress
    rw [target11084]
    exact ⟨move11084, price1342⟩
  · unfold CheckedAddress
    rw [target11085]
    exact ⟨move11085, price1322⟩

end Levine.RankThreeLowCharts.Chart6
