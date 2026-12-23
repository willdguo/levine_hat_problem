import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49717 : moveTest 49717 = true := by kernel_check_true
private theorem target49717 : target (flat 49717) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49718 : moveTest 49718 = true := by kernel_check_true
private theorem target49718 : target (flat 49718) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49719 : moveTest 49719 = true := by kernel_check_true
private theorem target49719 : target (flat 49719) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49720 : moveTest 49720 = true := by kernel_check_true
private theorem target49720 : target (flat 49720) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49721 : moveTest 49721 = true := by kernel_check_true
private theorem target49721 : target (flat 49721) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49722 : moveTest 49722 = true := by kernel_check_true
private theorem target49722 : target (flat 49722) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49723 : moveTest 49723 = true := by kernel_check_true
private theorem target49723 : target (flat 49723) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49724 : moveTest 49724 = true := by kernel_check_true
private theorem target49724 : target (flat 49724) = 17083 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 49717 ≤ a) (hi : a < 49725) :
    CheckedAddress a := by
  have choice : a = 49717 ∨ a = 49718 ∨ a = 49719 ∨ a = 49720 ∨ a = 49721 ∨ a = 49722 ∨ a = 49723 ∨ a = 49724 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49717]
    exact ⟨move49717, price17086⟩
  · unfold CheckedAddress
    rw [target49718]
    exact ⟨move49718, price17095⟩
  · unfold CheckedAddress
    rw [target49719]
    exact ⟨move49719, price17090⟩
  · unfold CheckedAddress
    rw [target49720]
    exact ⟨move49720, price17086⟩
  · unfold CheckedAddress
    rw [target49721]
    exact ⟨move49721, price17088⟩
  · unfold CheckedAddress
    rw [target49722]
    exact ⟨move49722, price17088⟩
  · unfold CheckedAddress
    rw [target49723]
    exact ⟨move49723, price17084⟩
  · unfold CheckedAddress
    rw [target49724]
    exact ⟨move49724, price17083⟩

end Levine.RankThreeLowCharts.Chart242
