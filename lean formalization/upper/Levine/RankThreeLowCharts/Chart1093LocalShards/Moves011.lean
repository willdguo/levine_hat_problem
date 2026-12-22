import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109175 : moveTest 109175 = true := by kernel_check_true
private theorem target109175 : target (flat 109175) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109176 : moveTest 109176 = true := by kernel_check_true
private theorem target109176 : target (flat 109176) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109177 : moveTest 109177 = true := by kernel_check_true
private theorem target109177 : target (flat 109177) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109178 : moveTest 109178 = true := by kernel_check_true
private theorem target109178 : target (flat 109178) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109179 : moveTest 109179 = true := by kernel_check_true
private theorem target109179 : target (flat 109179) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109180 : moveTest 109180 = true := by kernel_check_true
private theorem target109180 : target (flat 109180) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109181 : moveTest 109181 = true := by kernel_check_true
private theorem target109181 : target (flat 109181) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109182 : moveTest 109182 = true := by kernel_check_true
private theorem target109182 : target (flat 109182) = 45843 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 109175 ≤ a) (hi : a < 109183) :
    CheckedAddress a := by
  have choice : a = 109175 ∨ a = 109176 ∨ a = 109177 ∨ a = 109178 ∨ a = 109179 ∨ a = 109180 ∨ a = 109181 ∨ a = 109182 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109175]
    exact ⟨move109175, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109176]
    exact ⟨move109176, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109177]
    exact ⟨move109177, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109178]
    exact ⟨move109178, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109179]
    exact ⟨move109179, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109180]
    exact ⟨move109180, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109181]
    exact ⟨move109181, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109182]
    exact ⟨move109182, price45843, caps45843⟩

end Levine.RankThreeLowCharts.Chart1093
