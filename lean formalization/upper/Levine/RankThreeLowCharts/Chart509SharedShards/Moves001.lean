import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80232 : moveTest 80232 = true := by kernel_check_true
private theorem target80232 : target (flat 80232) = 30769 := of_decide_eq_true (by kernel_check_true)

private theorem move80233 : moveTest 80233 = true := by kernel_check_true
private theorem target80233 : target (flat 80233) = 30760 := of_decide_eq_true (by kernel_check_true)

private theorem move80234 : moveTest 80234 = true := by kernel_check_true
private theorem target80234 : target (flat 80234) = 30730 := of_decide_eq_true (by kernel_check_true)

private theorem move80235 : moveTest 80235 = true := by kernel_check_true
private theorem target80235 : target (flat 80235) = 30735 := of_decide_eq_true (by kernel_check_true)

private theorem move80236 : moveTest 80236 = true := by kernel_check_true
private theorem target80236 : target (flat 80236) = 30768 := of_decide_eq_true (by kernel_check_true)

private theorem move80237 : moveTest 80237 = true := by kernel_check_true
private theorem target80237 : target (flat 80237) = 30746 := of_decide_eq_true (by kernel_check_true)

private theorem move80238 : moveTest 80238 = true := by kernel_check_true
private theorem target80238 : target (flat 80238) = 30738 := of_decide_eq_true (by kernel_check_true)

private theorem move80239 : moveTest 80239 = true := by kernel_check_true
private theorem target80239 : target (flat 80239) = 30730 := of_decide_eq_true (by kernel_check_true)

private theorem move80240 : moveTest 80240 = true := by kernel_check_true
private theorem target80240 : target (flat 80240) = 30768 := of_decide_eq_true (by kernel_check_true)

private theorem move80241 : moveTest 80241 = true := by kernel_check_true
private theorem target80241 : target (flat 80241) = 30739 := of_decide_eq_true (by kernel_check_true)

private theorem move80242 : moveTest 80242 = true := by kernel_check_true
private theorem target80242 : target (flat 80242) = 30732 := of_decide_eq_true (by kernel_check_true)

private theorem move80243 : moveTest 80243 = true := by kernel_check_true
private theorem target80243 : target (flat 80243) = 30769 := of_decide_eq_true (by kernel_check_true)

private theorem move80244 : moveTest 80244 = true := by kernel_check_true
private theorem target80244 : target (flat 80244) = 30746 := of_decide_eq_true (by kernel_check_true)

private theorem move80245 : moveTest 80245 = true := by kernel_check_true
private theorem target80245 : target (flat 80245) = 30760 := of_decide_eq_true (by kernel_check_true)

private theorem move80246 : moveTest 80246 = true := by kernel_check_true
private theorem target80246 : target (flat 80246) = 30735 := of_decide_eq_true (by kernel_check_true)

private theorem move80247 : moveTest 80247 = true := by kernel_check_true
private theorem target80247 : target (flat 80247) = 30737 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 80232 ≤ a) (hi : a < 80248) :
    CheckedAddress a := by
  have choice : a = 80232 ∨ a = 80233 ∨ a = 80234 ∨ a = 80235 ∨ a = 80236 ∨ a = 80237 ∨ a = 80238 ∨ a = 80239 ∨ a = 80240 ∨ a = 80241 ∨ a = 80242 ∨ a = 80243 ∨ a = 80244 ∨ a = 80245 ∨ a = 80246 ∨ a = 80247 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80232]
    exact ⟨move80232, price30769⟩
  · unfold CheckedAddress
    rw [target80233]
    exact ⟨move80233, price30760⟩
  · unfold CheckedAddress
    rw [target80234]
    exact ⟨move80234, price30730⟩
  · unfold CheckedAddress
    rw [target80235]
    exact ⟨move80235, price30735⟩
  · unfold CheckedAddress
    rw [target80236]
    exact ⟨move80236, price30768⟩
  · unfold CheckedAddress
    rw [target80237]
    exact ⟨move80237, price30746⟩
  · unfold CheckedAddress
    rw [target80238]
    exact ⟨move80238, price30738⟩
  · unfold CheckedAddress
    rw [target80239]
    exact ⟨move80239, price30730⟩
  · unfold CheckedAddress
    rw [target80240]
    exact ⟨move80240, price30768⟩
  · unfold CheckedAddress
    rw [target80241]
    exact ⟨move80241, price30739⟩
  · unfold CheckedAddress
    rw [target80242]
    exact ⟨move80242, price30732⟩
  · unfold CheckedAddress
    rw [target80243]
    exact ⟨move80243, price30769⟩
  · unfold CheckedAddress
    rw [target80244]
    exact ⟨move80244, price30746⟩
  · unfold CheckedAddress
    rw [target80245]
    exact ⟨move80245, price30760⟩
  · unfold CheckedAddress
    rw [target80246]
    exact ⟨move80246, price30735⟩
  · unfold CheckedAddress
    rw [target80247]
    exact ⟨move80247, price30737⟩

end Levine.RankThreeLowCharts.Chart509
