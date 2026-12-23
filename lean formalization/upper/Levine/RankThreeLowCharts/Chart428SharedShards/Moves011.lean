import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68083 : moveTest 68083 = true := by kernel_check_true
private theorem target68083 : target (flat 68083) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68084 : moveTest 68084 = true := by kernel_check_true
private theorem target68084 : target (flat 68084) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68085 : moveTest 68085 = true := by kernel_check_true
private theorem target68085 : target (flat 68085) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68086 : moveTest 68086 = true := by kernel_check_true
private theorem target68086 : target (flat 68086) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68087 : moveTest 68087 = true := by kernel_check_true
private theorem target68087 : target (flat 68087) = 24097 := of_decide_eq_true (by kernel_check_true)

private theorem move68088 : moveTest 68088 = true := by kernel_check_true
private theorem target68088 : target (flat 68088) = 24100 := of_decide_eq_true (by kernel_check_true)

private theorem move68089 : moveTest 68089 = true := by kernel_check_true
private theorem target68089 : target (flat 68089) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68090 : moveTest 68090 = true := by kernel_check_true
private theorem target68090 : target (flat 68090) = 24093 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 68083 ≤ a) (hi : a < 68091) :
    CheckedAddress a := by
  have choice : a = 68083 ∨ a = 68084 ∨ a = 68085 ∨ a = 68086 ∨ a = 68087 ∨ a = 68088 ∨ a = 68089 ∨ a = 68090 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68083]
    exact ⟨move68083, price24090⟩
  · unfold CheckedAddress
    rw [target68084]
    exact ⟨move68084, price24090⟩
  · unfold CheckedAddress
    rw [target68085]
    exact ⟨move68085, price24093⟩
  · unfold CheckedAddress
    rw [target68086]
    exact ⟨move68086, price24097⟩
  · unfold CheckedAddress
    rw [target68087]
    exact ⟨move68087, price24097⟩
  · unfold CheckedAddress
    rw [target68088]
    exact ⟨move68088, price24100⟩
  · unfold CheckedAddress
    rw [target68089]
    exact ⟨move68089, price24079⟩
  · unfold CheckedAddress
    rw [target68090]
    exact ⟨move68090, price24093⟩

end Levine.RankThreeLowCharts.Chart428
