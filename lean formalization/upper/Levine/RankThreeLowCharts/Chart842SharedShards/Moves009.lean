import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98989 : moveTest 98989 = true := by kernel_check_true
private theorem target98989 : target (flat 98989) = 42247 := of_decide_eq_true (by kernel_check_true)

private theorem move98990 : moveTest 98990 = true := by kernel_check_true
private theorem target98990 : target (flat 98990) = 42251 := of_decide_eq_true (by kernel_check_true)

private theorem move98991 : moveTest 98991 = true := by kernel_check_true
private theorem target98991 : target (flat 98991) = 42221 := of_decide_eq_true (by kernel_check_true)

private theorem move98992 : moveTest 98992 = true := by kernel_check_true
private theorem target98992 : target (flat 98992) = 42222 := of_decide_eq_true (by kernel_check_true)

private theorem move98993 : moveTest 98993 = true := by kernel_check_true
private theorem target98993 : target (flat 98993) = 42246 := of_decide_eq_true (by kernel_check_true)

private theorem move98994 : moveTest 98994 = true := by kernel_check_true
private theorem target98994 : target (flat 98994) = 42248 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 98989 ≤ a) (hi : a < 98995) :
    CheckedAddress a := by
  have choice : a = 98989 ∨ a = 98990 ∨ a = 98991 ∨ a = 98992 ∨ a = 98993 ∨ a = 98994 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98989]
    exact ⟨move98989, price42247⟩
  · unfold CheckedAddress
    rw [target98990]
    exact ⟨move98990, price42251⟩
  · unfold CheckedAddress
    rw [target98991]
    exact ⟨move98991, price42221⟩
  · unfold CheckedAddress
    rw [target98992]
    exact ⟨move98992, price42222⟩
  · unfold CheckedAddress
    rw [target98993]
    exact ⟨move98993, price42246⟩
  · unfold CheckedAddress
    rw [target98994]
    exact ⟨move98994, price42248⟩

end Levine.RankThreeLowCharts.Chart842
