import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49765 : moveTest 49765 = true := by kernel_check_true
private theorem target49765 : target (flat 49765) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49766 : moveTest 49766 = true := by kernel_check_true
private theorem target49766 : target (flat 49766) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49767 : moveTest 49767 = true := by kernel_check_true
private theorem target49767 : target (flat 49767) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49768 : moveTest 49768 = true := by kernel_check_true
private theorem target49768 : target (flat 49768) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49769 : moveTest 49769 = true := by kernel_check_true
private theorem target49769 : target (flat 49769) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49770 : moveTest 49770 = true := by kernel_check_true
private theorem target49770 : target (flat 49770) = 17083 := of_decide_eq_true (by kernel_check_true)

private theorem move49771 : moveTest 49771 = true := by kernel_check_true
private theorem target49771 : target (flat 49771) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49772 : moveTest 49772 = true := by kernel_check_true
private theorem target49772 : target (flat 49772) = 17091 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 49765 ≤ a) (hi : a < 49773) :
    CheckedAddress a := by
  have choice : a = 49765 ∨ a = 49766 ∨ a = 49767 ∨ a = 49768 ∨ a = 49769 ∨ a = 49770 ∨ a = 49771 ∨ a = 49772 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49765]
    exact ⟨move49765, price17090⟩
  · unfold CheckedAddress
    rw [target49766]
    exact ⟨move49766, price17088⟩
  · unfold CheckedAddress
    rw [target49767]
    exact ⟨move49767, price17089⟩
  · unfold CheckedAddress
    rw [target49768]
    exact ⟨move49768, price17097⟩
  · unfold CheckedAddress
    rw [target49769]
    exact ⟨move49769, price17090⟩
  · unfold CheckedAddress
    rw [target49770]
    exact ⟨move49770, price17083⟩
  · unfold CheckedAddress
    rw [target49771]
    exact ⟨move49771, price17084⟩
  · unfold CheckedAddress
    rw [target49772]
    exact ⟨move49772, price17091⟩

end Levine.RankThreeLowCharts.Chart242
