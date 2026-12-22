import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109103 : moveTest 109103 = true := by kernel_check_true
private theorem target109103 : target (flat 109103) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109104 : moveTest 109104 = true := by kernel_check_true
private theorem target109104 : target (flat 109104) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109105 : moveTest 109105 = true := by kernel_check_true
private theorem target109105 : target (flat 109105) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109106 : moveTest 109106 = true := by kernel_check_true
private theorem target109106 : target (flat 109106) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109107 : moveTest 109107 = true := by kernel_check_true
private theorem target109107 : target (flat 109107) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109108 : moveTest 109108 = true := by kernel_check_true
private theorem target109108 : target (flat 109108) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109109 : moveTest 109109 = true := by kernel_check_true
private theorem target109109 : target (flat 109109) = 45842 := of_decide_eq_true (by kernel_check_true)

private theorem move109110 : moveTest 109110 = true := by kernel_check_true
private theorem target109110 : target (flat 109110) = 45842 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 109103 ≤ a) (hi : a < 109111) :
    CheckedAddress a := by
  have choice : a = 109103 ∨ a = 109104 ∨ a = 109105 ∨ a = 109106 ∨ a = 109107 ∨ a = 109108 ∨ a = 109109 ∨ a = 109110 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109103]
    exact ⟨move109103, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109104]
    exact ⟨move109104, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109105]
    exact ⟨move109105, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109106]
    exact ⟨move109106, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109107]
    exact ⟨move109107, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109108]
    exact ⟨move109108, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109109]
    exact ⟨move109109, price45842, caps45842⟩
  · unfold CheckedAddress
    rw [target109110]
    exact ⟨move109110, price45842, caps45842⟩

end Levine.RankThreeLowCharts.Chart1093
