import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68395 : moveTest 68395 = true := by kernel_check_true
private theorem target68395 : target (flat 68395) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68396 : moveTest 68396 = true := by kernel_check_true
private theorem target68396 : target (flat 68396) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68397 : moveTest 68397 = true := by kernel_check_true
private theorem target68397 : target (flat 68397) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68398 : moveTest 68398 = true := by kernel_check_true
private theorem target68398 : target (flat 68398) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68399 : moveTest 68399 = true := by kernel_check_true
private theorem target68399 : target (flat 68399) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68400 : moveTest 68400 = true := by kernel_check_true
private theorem target68400 : target (flat 68400) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68401 : moveTest 68401 = true := by kernel_check_true
private theorem target68401 : target (flat 68401) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68402 : moveTest 68402 = true := by kernel_check_true
private theorem target68402 : target (flat 68402) = 24096 := of_decide_eq_true (by kernel_check_true)

theorem moves50 (a : ℕ) (lo : 68395 ≤ a) (hi : a < 68403) :
    CheckedAddress a := by
  have choice : a = 68395 ∨ a = 68396 ∨ a = 68397 ∨ a = 68398 ∨ a = 68399 ∨ a = 68400 ∨ a = 68401 ∨ a = 68402 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68395]
    exact ⟨move68395, price24084⟩
  · unfold CheckedAddress
    rw [target68396]
    exact ⟨move68396, price24086⟩
  · unfold CheckedAddress
    rw [target68397]
    exact ⟨move68397, price24086⟩
  · unfold CheckedAddress
    rw [target68398]
    exact ⟨move68398, price24083⟩
  · unfold CheckedAddress
    rw [target68399]
    exact ⟨move68399, price24085⟩
  · unfold CheckedAddress
    rw [target68400]
    exact ⟨move68400, price24094⟩
  · unfold CheckedAddress
    rw [target68401]
    exact ⟨move68401, price24094⟩
  · unfold CheckedAddress
    rw [target68402]
    exact ⟨move68402, price24096⟩

end Levine.RankThreeLowCharts.Chart428
