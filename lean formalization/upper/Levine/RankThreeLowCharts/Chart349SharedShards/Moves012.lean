import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62310 : moveTest 62310 = true := by kernel_check_true
private theorem target62310 : target (flat 62310) = 21107 := of_decide_eq_true (by kernel_check_true)

private theorem move62311 : moveTest 62311 = true := by kernel_check_true
private theorem target62311 : target (flat 62311) = 21099 := of_decide_eq_true (by kernel_check_true)

private theorem move62312 : moveTest 62312 = true := by kernel_check_true
private theorem target62312 : target (flat 62312) = 21123 := of_decide_eq_true (by kernel_check_true)

private theorem move62313 : moveTest 62313 = true := by kernel_check_true
private theorem target62313 : target (flat 62313) = 21123 := of_decide_eq_true (by kernel_check_true)

private theorem move62314 : moveTest 62314 = true := by kernel_check_true
private theorem target62314 : target (flat 62314) = 21121 := of_decide_eq_true (by kernel_check_true)

private theorem move62315 : moveTest 62315 = true := by kernel_check_true
private theorem target62315 : target (flat 62315) = 21105 := of_decide_eq_true (by kernel_check_true)

private theorem move62316 : moveTest 62316 = true := by kernel_check_true
private theorem target62316 : target (flat 62316) = 21122 := of_decide_eq_true (by kernel_check_true)

private theorem move62317 : moveTest 62317 = true := by kernel_check_true
private theorem target62317 : target (flat 62317) = 21121 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 62310 ≤ a) (hi : a < 62318) :
    CheckedAddress a := by
  have choice : a = 62310 ∨ a = 62311 ∨ a = 62312 ∨ a = 62313 ∨ a = 62314 ∨ a = 62315 ∨ a = 62316 ∨ a = 62317 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62310]
    exact ⟨move62310, price21107⟩
  · unfold CheckedAddress
    rw [target62311]
    exact ⟨move62311, price21099⟩
  · unfold CheckedAddress
    rw [target62312]
    exact ⟨move62312, price21123⟩
  · unfold CheckedAddress
    rw [target62313]
    exact ⟨move62313, price21123⟩
  · unfold CheckedAddress
    rw [target62314]
    exact ⟨move62314, price21121⟩
  · unfold CheckedAddress
    rw [target62315]
    exact ⟨move62315, price21105⟩
  · unfold CheckedAddress
    rw [target62316]
    exact ⟨move62316, price21122⟩
  · unfold CheckedAddress
    rw [target62317]
    exact ⟨move62317, price21121⟩

end Levine.RankThreeLowCharts.Chart349
