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

private theorem move49797 : moveTest 49797 = true := by kernel_check_true
private theorem target49797 : target (flat 49797) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49798 : moveTest 49798 = true := by kernel_check_true
private theorem target49798 : target (flat 49798) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49799 : moveTest 49799 = true := by kernel_check_true
private theorem target49799 : target (flat 49799) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49800 : moveTest 49800 = true := by kernel_check_true
private theorem target49800 : target (flat 49800) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49801 : moveTest 49801 = true := by kernel_check_true
private theorem target49801 : target (flat 49801) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49802 : moveTest 49802 = true := by kernel_check_true
private theorem target49802 : target (flat 49802) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49803 : moveTest 49803 = true := by kernel_check_true
private theorem target49803 : target (flat 49803) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49804 : moveTest 49804 = true := by kernel_check_true
private theorem target49804 : target (flat 49804) = 17095 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 49797 ≤ a) (hi : a < 49805) :
    CheckedAddress a := by
  have choice : a = 49797 ∨ a = 49798 ∨ a = 49799 ∨ a = 49800 ∨ a = 49801 ∨ a = 49802 ∨ a = 49803 ∨ a = 49804 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49797]
    exact ⟨move49797, price17088⟩
  · unfold CheckedAddress
    rw [target49798]
    exact ⟨move49798, price17085⟩
  · unfold CheckedAddress
    rw [target49799]
    exact ⟨move49799, price17085⟩
  · unfold CheckedAddress
    rw [target49800]
    exact ⟨move49800, price17088⟩
  · unfold CheckedAddress
    rw [target49801]
    exact ⟨move49801, price17089⟩
  · unfold CheckedAddress
    rw [target49802]
    exact ⟨move49802, price17086⟩
  · unfold CheckedAddress
    rw [target49803]
    exact ⟨move49803, price17090⟩
  · unfold CheckedAddress
    rw [target49804]
    exact ⟨move49804, price17095⟩

end Levine.RankThreeLowCharts.Chart242
