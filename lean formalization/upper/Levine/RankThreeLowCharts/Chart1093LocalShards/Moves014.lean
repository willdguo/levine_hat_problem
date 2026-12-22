import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109199 : moveTest 109199 = true := by kernel_check_true
private theorem target109199 : target (flat 109199) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109200 : moveTest 109200 = true := by kernel_check_true
private theorem target109200 : target (flat 109200) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109201 : moveTest 109201 = true := by kernel_check_true
private theorem target109201 : target (flat 109201) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109202 : moveTest 109202 = true := by kernel_check_true
private theorem target109202 : target (flat 109202) = 45841 := of_decide_eq_true (by kernel_check_true)

private theorem move109203 : moveTest 109203 = true := by kernel_check_true
private theorem target109203 : target (flat 109203) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109204 : moveTest 109204 = true := by kernel_check_true
private theorem target109204 : target (flat 109204) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109205 : moveTest 109205 = true := by kernel_check_true
private theorem target109205 : target (flat 109205) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109206 : moveTest 109206 = true := by kernel_check_true
private theorem target109206 : target (flat 109206) = 45836 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 109199 ≤ a) (hi : a < 109207) :
    CheckedAddress a := by
  have choice : a = 109199 ∨ a = 109200 ∨ a = 109201 ∨ a = 109202 ∨ a = 109203 ∨ a = 109204 ∨ a = 109205 ∨ a = 109206 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109199]
    exact ⟨move109199, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109200]
    exact ⟨move109200, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109201]
    exact ⟨move109201, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109202]
    exact ⟨move109202, price45841, caps45841⟩
  · unfold CheckedAddress
    rw [target109203]
    exact ⟨move109203, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109204]
    exact ⟨move109204, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109205]
    exact ⟨move109205, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109206]
    exact ⟨move109206, price45836, caps45836⟩

end Levine.RankThreeLowCharts.Chart1093
