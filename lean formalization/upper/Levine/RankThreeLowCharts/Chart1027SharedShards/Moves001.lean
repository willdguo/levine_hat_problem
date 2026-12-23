import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104778 : moveTest 104778 = true := by kernel_check_true
private theorem target104778 : target (flat 104778) = 45131 := of_decide_eq_true (by kernel_check_true)

private theorem move104779 : moveTest 104779 = true := by kernel_check_true
private theorem target104779 : target (flat 104779) = 45159 := of_decide_eq_true (by kernel_check_true)

private theorem move104780 : moveTest 104780 = true := by kernel_check_true
private theorem target104780 : target (flat 104780) = 45130 := of_decide_eq_true (by kernel_check_true)

private theorem move104781 : moveTest 104781 = true := by kernel_check_true
private theorem target104781 : target (flat 104781) = 45129 := of_decide_eq_true (by kernel_check_true)

private theorem move104782 : moveTest 104782 = true := by kernel_check_true
private theorem target104782 : target (flat 104782) = 45137 := of_decide_eq_true (by kernel_check_true)

private theorem move104783 : moveTest 104783 = true := by kernel_check_true
private theorem target104783 : target (flat 104783) = 45136 := of_decide_eq_true (by kernel_check_true)

private theorem move104784 : moveTest 104784 = true := by kernel_check_true
private theorem target104784 : target (flat 104784) = 45166 := of_decide_eq_true (by kernel_check_true)

private theorem move104785 : moveTest 104785 = true := by kernel_check_true
private theorem target104785 : target (flat 104785) = 45167 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 104778 ≤ a) (hi : a < 104786) :
    CheckedAddress a := by
  have choice : a = 104778 ∨ a = 104779 ∨ a = 104780 ∨ a = 104781 ∨ a = 104782 ∨ a = 104783 ∨ a = 104784 ∨ a = 104785 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104778]
    exact ⟨move104778, price45131⟩
  · unfold CheckedAddress
    rw [target104779]
    exact ⟨move104779, price45159⟩
  · unfold CheckedAddress
    rw [target104780]
    exact ⟨move104780, price45130⟩
  · unfold CheckedAddress
    rw [target104781]
    exact ⟨move104781, price45129⟩
  · unfold CheckedAddress
    rw [target104782]
    exact ⟨move104782, price45137⟩
  · unfold CheckedAddress
    rw [target104783]
    exact ⟨move104783, price45136⟩
  · unfold CheckedAddress
    rw [target104784]
    exact ⟨move104784, price45166⟩
  · unfold CheckedAddress
    rw [target104785]
    exact ⟨move104785, price45167⟩

end Levine.RankThreeLowCharts.Chart1027
