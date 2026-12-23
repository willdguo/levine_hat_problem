import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49781 : moveTest 49781 = true := by kernel_check_true
private theorem target49781 : target (flat 49781) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49782 : moveTest 49782 = true := by kernel_check_true
private theorem target49782 : target (flat 49782) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49783 : moveTest 49783 = true := by kernel_check_true
private theorem target49783 : target (flat 49783) = 17082 := of_decide_eq_true (by kernel_check_true)

private theorem move49784 : moveTest 49784 = true := by kernel_check_true
private theorem target49784 : target (flat 49784) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49785 : moveTest 49785 = true := by kernel_check_true
private theorem target49785 : target (flat 49785) = 17081 := of_decide_eq_true (by kernel_check_true)

private theorem move49786 : moveTest 49786 = true := by kernel_check_true
private theorem target49786 : target (flat 49786) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49787 : moveTest 49787 = true := by kernel_check_true
private theorem target49787 : target (flat 49787) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49788 : moveTest 49788 = true := by kernel_check_true
private theorem target49788 : target (flat 49788) = 17086 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 49781 ≤ a) (hi : a < 49789) :
    CheckedAddress a := by
  have choice : a = 49781 ∨ a = 49782 ∨ a = 49783 ∨ a = 49784 ∨ a = 49785 ∨ a = 49786 ∨ a = 49787 ∨ a = 49788 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49781]
    exact ⟨move49781, price17086⟩
  · unfold CheckedAddress
    rw [target49782]
    exact ⟨move49782, price17080⟩
  · unfold CheckedAddress
    rw [target49783]
    exact ⟨move49783, price17082⟩
  · unfold CheckedAddress
    rw [target49784]
    exact ⟨move49784, price17093⟩
  · unfold CheckedAddress
    rw [target49785]
    exact ⟨move49785, price17081⟩
  · unfold CheckedAddress
    rw [target49786]
    exact ⟨move49786, price17090⟩
  · unfold CheckedAddress
    rw [target49787]
    exact ⟨move49787, price17095⟩
  · unfold CheckedAddress
    rw [target49788]
    exact ⟨move49788, price17086⟩

end Levine.RankThreeLowCharts.Chart242
