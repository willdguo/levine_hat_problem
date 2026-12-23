import Levine.RankThreeLowCharts.Chart242SharedShards.Input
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

private theorem move49693 : moveTest 49693 = true := by kernel_check_true
private theorem target49693 : target (flat 49693) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49694 : moveTest 49694 = true := by kernel_check_true
private theorem target49694 : target (flat 49694) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49695 : moveTest 49695 = true := by kernel_check_true
private theorem target49695 : target (flat 49695) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49696 : moveTest 49696 = true := by kernel_check_true
private theorem target49696 : target (flat 49696) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49697 : moveTest 49697 = true := by kernel_check_true
private theorem target49697 : target (flat 49697) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49698 : moveTest 49698 = true := by kernel_check_true
private theorem target49698 : target (flat 49698) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49699 : moveTest 49699 = true := by kernel_check_true
private theorem target49699 : target (flat 49699) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49700 : moveTest 49700 = true := by kernel_check_true
private theorem target49700 : target (flat 49700) = 17095 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 49693 ≤ a) (hi : a < 49701) :
    CheckedAddress a := by
  have choice : a = 49693 ∨ a = 49694 ∨ a = 49695 ∨ a = 49696 ∨ a = 49697 ∨ a = 49698 ∨ a = 49699 ∨ a = 49700 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49693]
    exact ⟨move49693, price17085⟩
  · unfold CheckedAddress
    rw [target49694]
    exact ⟨move49694, price17088⟩
  · unfold CheckedAddress
    rw [target49695]
    exact ⟨move49695, price17088⟩
  · unfold CheckedAddress
    rw [target49696]
    exact ⟨move49696, price17085⟩
  · unfold CheckedAddress
    rw [target49697]
    exact ⟨move49697, price17089⟩
  · unfold CheckedAddress
    rw [target49698]
    exact ⟨move49698, price17086⟩
  · unfold CheckedAddress
    rw [target49699]
    exact ⟨move49699, price17090⟩
  · unfold CheckedAddress
    rw [target49700]
    exact ⟨move49700, price17095⟩

end Levine.RankThreeLowCharts.Chart242
