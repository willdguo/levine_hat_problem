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

private theorem move109215 : moveTest 109215 = true := by kernel_check_true
private theorem target109215 : target (flat 109215) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109216 : moveTest 109216 = true := by kernel_check_true
private theorem target109216 : target (flat 109216) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109217 : moveTest 109217 = true := by kernel_check_true
private theorem target109217 : target (flat 109217) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109218 : moveTest 109218 = true := by kernel_check_true
private theorem target109218 : target (flat 109218) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109219 : moveTest 109219 = true := by kernel_check_true
private theorem target109219 : target (flat 109219) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109220 : moveTest 109220 = true := by kernel_check_true
private theorem target109220 : target (flat 109220) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109221 : moveTest 109221 = true := by kernel_check_true
private theorem target109221 : target (flat 109221) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109222 : moveTest 109222 = true := by kernel_check_true
private theorem target109222 : target (flat 109222) = 45840 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 109215 ≤ a) (hi : a < 109223) :
    CheckedAddress a := by
  have choice : a = 109215 ∨ a = 109216 ∨ a = 109217 ∨ a = 109218 ∨ a = 109219 ∨ a = 109220 ∨ a = 109221 ∨ a = 109222 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109215]
    exact ⟨move109215, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109216]
    exact ⟨move109216, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109217]
    exact ⟨move109217, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109218]
    exact ⟨move109218, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109219]
    exact ⟨move109219, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109220]
    exact ⟨move109220, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109221]
    exact ⟨move109221, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109222]
    exact ⟨move109222, price45840, caps45840⟩

end Levine.RankThreeLowCharts.Chart1093
