import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49733 : moveTest 49733 = true := by kernel_check_true
private theorem target49733 : target (flat 49733) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49734 : moveTest 49734 = true := by kernel_check_true
private theorem target49734 : target (flat 49734) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49735 : moveTest 49735 = true := by kernel_check_true
private theorem target49735 : target (flat 49735) = 17091 := of_decide_eq_true (by kernel_check_true)

private theorem move49736 : moveTest 49736 = true := by kernel_check_true
private theorem target49736 : target (flat 49736) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49737 : moveTest 49737 = true := by kernel_check_true
private theorem target49737 : target (flat 49737) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49738 : moveTest 49738 = true := by kernel_check_true
private theorem target49738 : target (flat 49738) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49739 : moveTest 49739 = true := by kernel_check_true
private theorem target49739 : target (flat 49739) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49740 : moveTest 49740 = true := by kernel_check_true
private theorem target49740 : target (flat 49740) = 17085 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 49733 ≤ a) (hi : a < 49741) :
    CheckedAddress a := by
  have choice : a = 49733 ∨ a = 49734 ∨ a = 49735 ∨ a = 49736 ∨ a = 49737 ∨ a = 49738 ∨ a = 49739 ∨ a = 49740 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49733]
    exact ⟨move49733, price17090⟩
  · unfold CheckedAddress
    rw [target49734]
    exact ⟨move49734, price17089⟩
  · unfold CheckedAddress
    rw [target49735]
    exact ⟨move49735, price17091⟩
  · unfold CheckedAddress
    rw [target49736]
    exact ⟨move49736, price17093⟩
  · unfold CheckedAddress
    rw [target49737]
    exact ⟨move49737, price17088⟩
  · unfold CheckedAddress
    rw [target49738]
    exact ⟨move49738, price17085⟩
  · unfold CheckedAddress
    rw [target49739]
    exact ⟨move49739, price17088⟩
  · unfold CheckedAddress
    rw [target49740]
    exact ⟨move49740, price17085⟩

end Levine.RankThreeLowCharts.Chart242
