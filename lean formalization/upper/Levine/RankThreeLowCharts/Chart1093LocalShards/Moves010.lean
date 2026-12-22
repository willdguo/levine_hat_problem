import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109167 : moveTest 109167 = true := by kernel_check_true
private theorem target109167 : target (flat 109167) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109168 : moveTest 109168 = true := by kernel_check_true
private theorem target109168 : target (flat 109168) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109169 : moveTest 109169 = true := by kernel_check_true
private theorem target109169 : target (flat 109169) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109170 : moveTest 109170 = true := by kernel_check_true
private theorem target109170 : target (flat 109170) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109171 : moveTest 109171 = true := by kernel_check_true
private theorem target109171 : target (flat 109171) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109172 : moveTest 109172 = true := by kernel_check_true
private theorem target109172 : target (flat 109172) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109173 : moveTest 109173 = true := by kernel_check_true
private theorem target109173 : target (flat 109173) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109174 : moveTest 109174 = true := by kernel_check_true
private theorem target109174 : target (flat 109174) = 45837 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 109167 ≤ a) (hi : a < 109175) :
    CheckedAddress a := by
  have choice : a = 109167 ∨ a = 109168 ∨ a = 109169 ∨ a = 109170 ∨ a = 109171 ∨ a = 109172 ∨ a = 109173 ∨ a = 109174 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109167]
    exact ⟨move109167, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109168]
    exact ⟨move109168, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109169]
    exact ⟨move109169, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109170]
    exact ⟨move109170, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109171]
    exact ⟨move109171, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109172]
    exact ⟨move109172, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109173]
    exact ⟨move109173, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109174]
    exact ⟨move109174, price45837, caps45837⟩

end Levine.RankThreeLowCharts.Chart1093
