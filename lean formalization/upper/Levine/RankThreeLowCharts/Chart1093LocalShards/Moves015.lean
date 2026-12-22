import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109207 : moveTest 109207 = true := by kernel_check_true
private theorem target109207 : target (flat 109207) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109208 : moveTest 109208 = true := by kernel_check_true
private theorem target109208 : target (flat 109208) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109209 : moveTest 109209 = true := by kernel_check_true
private theorem target109209 : target (flat 109209) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109210 : moveTest 109210 = true := by kernel_check_true
private theorem target109210 : target (flat 109210) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109211 : moveTest 109211 = true := by kernel_check_true
private theorem target109211 : target (flat 109211) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109212 : moveTest 109212 = true := by kernel_check_true
private theorem target109212 : target (flat 109212) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109213 : moveTest 109213 = true := by kernel_check_true
private theorem target109213 : target (flat 109213) = 45836 := of_decide_eq_true (by kernel_check_true)

private theorem move109214 : moveTest 109214 = true := by kernel_check_true
private theorem target109214 : target (flat 109214) = 45836 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 109207 ≤ a) (hi : a < 109215) :
    CheckedAddress a := by
  have choice : a = 109207 ∨ a = 109208 ∨ a = 109209 ∨ a = 109210 ∨ a = 109211 ∨ a = 109212 ∨ a = 109213 ∨ a = 109214 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109207]
    exact ⟨move109207, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109208]
    exact ⟨move109208, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109209]
    exact ⟨move109209, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109210]
    exact ⟨move109210, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109211]
    exact ⟨move109211, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109212]
    exact ⟨move109212, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109213]
    exact ⟨move109213, price45836, caps45836⟩
  · unfold CheckedAddress
    rw [target109214]
    exact ⟨move109214, price45836, caps45836⟩

end Levine.RankThreeLowCharts.Chart1093
