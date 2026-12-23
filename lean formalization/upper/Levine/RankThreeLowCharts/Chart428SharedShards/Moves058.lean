import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68459 : moveTest 68459 = true := by kernel_check_true
private theorem target68459 : target (flat 68459) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68460 : moveTest 68460 = true := by kernel_check_true
private theorem target68460 : target (flat 68460) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68461 : moveTest 68461 = true := by kernel_check_true
private theorem target68461 : target (flat 68461) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68462 : moveTest 68462 = true := by kernel_check_true
private theorem target68462 : target (flat 68462) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68463 : moveTest 68463 = true := by kernel_check_true
private theorem target68463 : target (flat 68463) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68464 : moveTest 68464 = true := by kernel_check_true
private theorem target68464 : target (flat 68464) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68465 : moveTest 68465 = true := by kernel_check_true
private theorem target68465 : target (flat 68465) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68466 : moveTest 68466 = true := by kernel_check_true
private theorem target68466 : target (flat 68466) = 24094 := of_decide_eq_true (by kernel_check_true)

theorem moves58 (a : ℕ) (lo : 68459 ≤ a) (hi : a < 68467) :
    CheckedAddress a := by
  have choice : a = 68459 ∨ a = 68460 ∨ a = 68461 ∨ a = 68462 ∨ a = 68463 ∨ a = 68464 ∨ a = 68465 ∨ a = 68466 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68459]
    exact ⟨move68459, price24110⟩
  · unfold CheckedAddress
    rw [target68460]
    exact ⟨move68460, price24110⟩
  · unfold CheckedAddress
    rw [target68461]
    exact ⟨move68461, price24109⟩
  · unfold CheckedAddress
    rw [target68462]
    exact ⟨move68462, price24109⟩
  · unfold CheckedAddress
    rw [target68463]
    exact ⟨move68463, price24090⟩
  · unfold CheckedAddress
    rw [target68464]
    exact ⟨move68464, price24090⟩
  · unfold CheckedAddress
    rw [target68465]
    exact ⟨move68465, price24094⟩
  · unfold CheckedAddress
    rw [target68466]
    exact ⟨move68466, price24094⟩

end Levine.RankThreeLowCharts.Chart428
