import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58337 : moveTest 58337 = true := by kernel_check_true
private theorem target58337 : target (flat 58337) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58338 : moveTest 58338 = true := by kernel_check_true
private theorem target58338 : target (flat 58338) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58339 : moveTest 58339 = true := by kernel_check_true
private theorem target58339 : target (flat 58339) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58340 : moveTest 58340 = true := by kernel_check_true
private theorem target58340 : target (flat 58340) = 19164 := of_decide_eq_true (by kernel_check_true)

private theorem move58341 : moveTest 58341 = true := by kernel_check_true
private theorem target58341 : target (flat 58341) = 19155 := of_decide_eq_true (by kernel_check_true)

private theorem move58342 : moveTest 58342 = true := by kernel_check_true
private theorem target58342 : target (flat 58342) = 19143 := of_decide_eq_true (by kernel_check_true)

private theorem move58343 : moveTest 58343 = true := by kernel_check_true
private theorem target58343 : target (flat 58343) = 19156 := of_decide_eq_true (by kernel_check_true)

private theorem move58344 : moveTest 58344 = true := by kernel_check_true
private theorem target58344 : target (flat 58344) = 19156 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 58337 ≤ a) (hi : a < 58345) :
    CheckedAddress a := by
  have choice : a = 58337 ∨ a = 58338 ∨ a = 58339 ∨ a = 58340 ∨ a = 58341 ∨ a = 58342 ∨ a = 58343 ∨ a = 58344 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58337]
    exact ⟨move58337, price19161⟩
  · unfold CheckedAddress
    rw [target58338]
    exact ⟨move58338, price19161⟩
  · unfold CheckedAddress
    rw [target58339]
    exact ⟨move58339, price19161⟩
  · unfold CheckedAddress
    rw [target58340]
    exact ⟨move58340, price19164⟩
  · unfold CheckedAddress
    rw [target58341]
    exact ⟨move58341, price19155⟩
  · unfold CheckedAddress
    rw [target58342]
    exact ⟨move58342, price19143⟩
  · unfold CheckedAddress
    rw [target58343]
    exact ⟨move58343, price19156⟩
  · unfold CheckedAddress
    rw [target58344]
    exact ⟨move58344, price19156⟩

end Levine.RankThreeLowCharts.Chart290
