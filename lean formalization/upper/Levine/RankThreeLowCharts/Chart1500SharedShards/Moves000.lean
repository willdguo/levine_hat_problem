import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115497 : moveTest 115497 = true := by kernel_check_true
private theorem target115497 : target (flat 115497) = 50403 := of_decide_eq_true (by kernel_check_true)

private theorem move115498 : moveTest 115498 = true := by kernel_check_true
private theorem target115498 : target (flat 115498) = 50437 := of_decide_eq_true (by kernel_check_true)

private theorem move115499 : moveTest 115499 = true := by kernel_check_true
private theorem target115499 : target (flat 115499) = 50403 := of_decide_eq_true (by kernel_check_true)

private theorem move115500 : moveTest 115500 = true := by kernel_check_true
private theorem target115500 : target (flat 115500) = 50437 := of_decide_eq_true (by kernel_check_true)

private theorem move115501 : moveTest 115501 = true := by kernel_check_true
private theorem target115501 : target (flat 115501) = 50401 := of_decide_eq_true (by kernel_check_true)

private theorem move115502 : moveTest 115502 = true := by kernel_check_true
private theorem target115502 : target (flat 115502) = 50431 := of_decide_eq_true (by kernel_check_true)

private theorem move115503 : moveTest 115503 = true := by kernel_check_true
private theorem target115503 : target (flat 115503) = 50431 := of_decide_eq_true (by kernel_check_true)

private theorem move115504 : moveTest 115504 = true := by kernel_check_true
private theorem target115504 : target (flat 115504) = 50429 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 115497 ≤ a) (hi : a < 115505) :
    CheckedAddress a := by
  have choice : a = 115497 ∨ a = 115498 ∨ a = 115499 ∨ a = 115500 ∨ a = 115501 ∨ a = 115502 ∨ a = 115503 ∨ a = 115504 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115497]
    exact ⟨move115497, price50403⟩
  · unfold CheckedAddress
    rw [target115498]
    exact ⟨move115498, price50437⟩
  · unfold CheckedAddress
    rw [target115499]
    exact ⟨move115499, price50403⟩
  · unfold CheckedAddress
    rw [target115500]
    exact ⟨move115500, price50437⟩
  · unfold CheckedAddress
    rw [target115501]
    exact ⟨move115501, price50401⟩
  · unfold CheckedAddress
    rw [target115502]
    exact ⟨move115502, price50431⟩
  · unfold CheckedAddress
    rw [target115503]
    exact ⟨move115503, price50431⟩
  · unfold CheckedAddress
    rw [target115504]
    exact ⟨move115504, price50429⟩

end Levine.RankThreeLowCharts.Chart1500
