import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109191 : moveTest 109191 = true := by kernel_check_true
private theorem target109191 : target (flat 109191) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109192 : moveTest 109192 = true := by kernel_check_true
private theorem target109192 : target (flat 109192) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109193 : moveTest 109193 = true := by kernel_check_true
private theorem target109193 : target (flat 109193) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109194 : moveTest 109194 = true := by kernel_check_true
private theorem target109194 : target (flat 109194) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109195 : moveTest 109195 = true := by kernel_check_true
private theorem target109195 : target (flat 109195) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109196 : moveTest 109196 = true := by kernel_check_true
private theorem target109196 : target (flat 109196) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109197 : moveTest 109197 = true := by kernel_check_true
private theorem target109197 : target (flat 109197) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109198 : moveTest 109198 = true := by kernel_check_true
private theorem target109198 : target (flat 109198) = 45844 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 109191 ≤ a) (hi : a < 109199) :
    CheckedAddress a := by
  have choice : a = 109191 ∨ a = 109192 ∨ a = 109193 ∨ a = 109194 ∨ a = 109195 ∨ a = 109196 ∨ a = 109197 ∨ a = 109198 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109191]
    exact ⟨move109191, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109192]
    exact ⟨move109192, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109193]
    exact ⟨move109193, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109194]
    exact ⟨move109194, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109195]
    exact ⟨move109195, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109196]
    exact ⟨move109196, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109197]
    exact ⟨move109197, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109198]
    exact ⟨move109198, price45844, caps45844⟩

end Levine.RankThreeLowCharts.Chart1093
