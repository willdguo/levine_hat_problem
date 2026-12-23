import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98981 : moveTest 98981 = true := by kernel_check_true
private theorem target98981 : target (flat 98981) = 42250 := of_decide_eq_true (by kernel_check_true)

private theorem move98982 : moveTest 98982 = true := by kernel_check_true
private theorem target98982 : target (flat 98982) = 42249 := of_decide_eq_true (by kernel_check_true)

private theorem move98983 : moveTest 98983 = true := by kernel_check_true
private theorem target98983 : target (flat 98983) = 42247 := of_decide_eq_true (by kernel_check_true)

private theorem move98984 : moveTest 98984 = true := by kernel_check_true
private theorem target98984 : target (flat 98984) = 42251 := of_decide_eq_true (by kernel_check_true)

private theorem move98985 : moveTest 98985 = true := by kernel_check_true
private theorem target98985 : target (flat 98985) = 42223 := of_decide_eq_true (by kernel_check_true)

private theorem move98986 : moveTest 98986 = true := by kernel_check_true
private theorem target98986 : target (flat 98986) = 42222 := of_decide_eq_true (by kernel_check_true)

private theorem move98987 : moveTest 98987 = true := by kernel_check_true
private theorem target98987 : target (flat 98987) = 42250 := of_decide_eq_true (by kernel_check_true)

private theorem move98988 : moveTest 98988 = true := by kernel_check_true
private theorem target98988 : target (flat 98988) = 42248 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 98981 ≤ a) (hi : a < 98989) :
    CheckedAddress a := by
  have choice : a = 98981 ∨ a = 98982 ∨ a = 98983 ∨ a = 98984 ∨ a = 98985 ∨ a = 98986 ∨ a = 98987 ∨ a = 98988 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98981]
    exact ⟨move98981, price42250⟩
  · unfold CheckedAddress
    rw [target98982]
    exact ⟨move98982, price42249⟩
  · unfold CheckedAddress
    rw [target98983]
    exact ⟨move98983, price42247⟩
  · unfold CheckedAddress
    rw [target98984]
    exact ⟨move98984, price42251⟩
  · unfold CheckedAddress
    rw [target98985]
    exact ⟨move98985, price42223⟩
  · unfold CheckedAddress
    rw [target98986]
    exact ⟨move98986, price42222⟩
  · unfold CheckedAddress
    rw [target98987]
    exact ⟨move98987, price42250⟩
  · unfold CheckedAddress
    rw [target98988]
    exact ⟨move98988, price42248⟩

end Levine.RankThreeLowCharts.Chart842
