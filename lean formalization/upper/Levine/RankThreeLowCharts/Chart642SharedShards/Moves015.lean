import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88969 : moveTest 88969 = true := by kernel_check_true
private theorem target88969 : target (flat 88969) = 36266 := of_decide_eq_true (by kernel_check_true)

private theorem move88970 : moveTest 88970 = true := by kernel_check_true
private theorem target88970 : target (flat 88970) = 36242 := of_decide_eq_true (by kernel_check_true)

private theorem move88971 : moveTest 88971 = true := by kernel_check_true
private theorem target88971 : target (flat 88971) = 36271 := of_decide_eq_true (by kernel_check_true)

private theorem move88972 : moveTest 88972 = true := by kernel_check_true
private theorem target88972 : target (flat 88972) = 36267 := of_decide_eq_true (by kernel_check_true)

private theorem move88973 : moveTest 88973 = true := by kernel_check_true
private theorem target88973 : target (flat 88973) = 36268 := of_decide_eq_true (by kernel_check_true)

private theorem move88974 : moveTest 88974 = true := by kernel_check_true
private theorem target88974 : target (flat 88974) = 36271 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 88969 ≤ a) (hi : a < 88975) :
    CheckedAddress a := by
  have choice : a = 88969 ∨ a = 88970 ∨ a = 88971 ∨ a = 88972 ∨ a = 88973 ∨ a = 88974 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88969]
    exact ⟨move88969, price36266⟩
  · unfold CheckedAddress
    rw [target88970]
    exact ⟨move88970, price36242⟩
  · unfold CheckedAddress
    rw [target88971]
    exact ⟨move88971, price36271⟩
  · unfold CheckedAddress
    rw [target88972]
    exact ⟨move88972, price36267⟩
  · unfold CheckedAddress
    rw [target88973]
    exact ⟨move88973, price36268⟩
  · unfold CheckedAddress
    rw [target88974]
    exact ⟨move88974, price36271⟩

end Levine.RankThreeLowCharts.Chart642
