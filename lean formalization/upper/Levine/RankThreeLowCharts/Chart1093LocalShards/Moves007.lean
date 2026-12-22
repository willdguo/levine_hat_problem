import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109143 : moveTest 109143 = true := by kernel_check_true
private theorem target109143 : target (flat 109143) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109144 : moveTest 109144 = true := by kernel_check_true
private theorem target109144 : target (flat 109144) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109145 : moveTest 109145 = true := by kernel_check_true
private theorem target109145 : target (flat 109145) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109146 : moveTest 109146 = true := by kernel_check_true
private theorem target109146 : target (flat 109146) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109147 : moveTest 109147 = true := by kernel_check_true
private theorem target109147 : target (flat 109147) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109148 : moveTest 109148 = true := by kernel_check_true
private theorem target109148 : target (flat 109148) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109149 : moveTest 109149 = true := by kernel_check_true
private theorem target109149 : target (flat 109149) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109150 : moveTest 109150 = true := by kernel_check_true
private theorem target109150 : target (flat 109150) = 45843 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 109143 ≤ a) (hi : a < 109151) :
    CheckedAddress a := by
  have choice : a = 109143 ∨ a = 109144 ∨ a = 109145 ∨ a = 109146 ∨ a = 109147 ∨ a = 109148 ∨ a = 109149 ∨ a = 109150 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109143]
    exact ⟨move109143, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109144]
    exact ⟨move109144, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109145]
    exact ⟨move109145, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109146]
    exact ⟨move109146, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109147]
    exact ⟨move109147, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109148]
    exact ⟨move109148, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109149]
    exact ⟨move109149, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109150]
    exact ⟨move109150, price45843, caps45843⟩

end Levine.RankThreeLowCharts.Chart1093
