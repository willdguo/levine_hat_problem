import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68059 : moveTest 68059 = true := by kernel_check_true
private theorem target68059 : target (flat 68059) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68060 : moveTest 68060 = true := by kernel_check_true
private theorem target68060 : target (flat 68060) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68061 : moveTest 68061 = true := by kernel_check_true
private theorem target68061 : target (flat 68061) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68062 : moveTest 68062 = true := by kernel_check_true
private theorem target68062 : target (flat 68062) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68063 : moveTest 68063 = true := by kernel_check_true
private theorem target68063 : target (flat 68063) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68064 : moveTest 68064 = true := by kernel_check_true
private theorem target68064 : target (flat 68064) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68065 : moveTest 68065 = true := by kernel_check_true
private theorem target68065 : target (flat 68065) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68066 : moveTest 68066 = true := by kernel_check_true
private theorem target68066 : target (flat 68066) = 24103 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 68059 ≤ a) (hi : a < 68067) :
    CheckedAddress a := by
  have choice : a = 68059 ∨ a = 68060 ∨ a = 68061 ∨ a = 68062 ∨ a = 68063 ∨ a = 68064 ∨ a = 68065 ∨ a = 68066 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68059]
    exact ⟨move68059, price24104⟩
  · unfold CheckedAddress
    rw [target68060]
    exact ⟨move68060, price24103⟩
  · unfold CheckedAddress
    rw [target68061]
    exact ⟨move68061, price24104⟩
  · unfold CheckedAddress
    rw [target68062]
    exact ⟨move68062, price24103⟩
  · unfold CheckedAddress
    rw [target68063]
    exact ⟨move68063, price24104⟩
  · unfold CheckedAddress
    rw [target68064]
    exact ⟨move68064, price24103⟩
  · unfold CheckedAddress
    rw [target68065]
    exact ⟨move68065, price24104⟩
  · unfold CheckedAddress
    rw [target68066]
    exact ⟨move68066, price24103⟩

end Levine.RankThreeLowCharts.Chart428
