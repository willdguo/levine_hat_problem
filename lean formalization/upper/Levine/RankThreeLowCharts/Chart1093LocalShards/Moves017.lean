import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109223 : moveTest 109223 = true := by kernel_check_true
private theorem target109223 : target (flat 109223) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109224 : moveTest 109224 = true := by kernel_check_true
private theorem target109224 : target (flat 109224) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109225 : moveTest 109225 = true := by kernel_check_true
private theorem target109225 : target (flat 109225) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109226 : moveTest 109226 = true := by kernel_check_true
private theorem target109226 : target (flat 109226) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109227 : moveTest 109227 = true := by kernel_check_true
private theorem target109227 : target (flat 109227) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109228 : moveTest 109228 = true := by kernel_check_true
private theorem target109228 : target (flat 109228) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109229 : moveTest 109229 = true := by kernel_check_true
private theorem target109229 : target (flat 109229) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109230 : moveTest 109230 = true := by kernel_check_true
private theorem target109230 : target (flat 109230) = 45838 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 109223 ≤ a) (hi : a < 109231) :
    CheckedAddress a := by
  have choice : a = 109223 ∨ a = 109224 ∨ a = 109225 ∨ a = 109226 ∨ a = 109227 ∨ a = 109228 ∨ a = 109229 ∨ a = 109230 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109223]
    exact ⟨move109223, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109224]
    exact ⟨move109224, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109225]
    exact ⟨move109225, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109226]
    exact ⟨move109226, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109227]
    exact ⟨move109227, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109228]
    exact ⟨move109228, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109229]
    exact ⟨move109229, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109230]
    exact ⟨move109230, price45838, caps45838⟩

end Levine.RankThreeLowCharts.Chart1093
