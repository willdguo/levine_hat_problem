import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49741 : moveTest 49741 = true := by kernel_check_true
private theorem target49741 : target (flat 49741) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49742 : moveTest 49742 = true := by kernel_check_true
private theorem target49742 : target (flat 49742) = 17082 := of_decide_eq_true (by kernel_check_true)

private theorem move49743 : moveTest 49743 = true := by kernel_check_true
private theorem target49743 : target (flat 49743) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49744 : moveTest 49744 = true := by kernel_check_true
private theorem target49744 : target (flat 49744) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49745 : moveTest 49745 = true := by kernel_check_true
private theorem target49745 : target (flat 49745) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49746 : moveTest 49746 = true := by kernel_check_true
private theorem target49746 : target (flat 49746) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49747 : moveTest 49747 = true := by kernel_check_true
private theorem target49747 : target (flat 49747) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49748 : moveTest 49748 = true := by kernel_check_true
private theorem target49748 : target (flat 49748) = 17089 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 49741 ≤ a) (hi : a < 49749) :
    CheckedAddress a := by
  have choice : a = 49741 ∨ a = 49742 ∨ a = 49743 ∨ a = 49744 ∨ a = 49745 ∨ a = 49746 ∨ a = 49747 ∨ a = 49748 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49741]
    exact ⟨move49741, price17084⟩
  · unfold CheckedAddress
    rw [target49742]
    exact ⟨move49742, price17082⟩
  · unfold CheckedAddress
    rw [target49743]
    exact ⟨move49743, price17095⟩
  · unfold CheckedAddress
    rw [target49744]
    exact ⟨move49744, price17097⟩
  · unfold CheckedAddress
    rw [target49745]
    exact ⟨move49745, price17095⟩
  · unfold CheckedAddress
    rw [target49746]
    exact ⟨move49746, price17097⟩
  · unfold CheckedAddress
    rw [target49747]
    exact ⟨move49747, price17090⟩
  · unfold CheckedAddress
    rw [target49748]
    exact ⟨move49748, price17089⟩

end Levine.RankThreeLowCharts.Chart242
