import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101474 : moveTest 101474 = true := by kernel_check_true
private theorem target101474 : target (flat 101474) = 43830 := of_decide_eq_true (by kernel_check_true)

private theorem move101475 : moveTest 101475 = true := by kernel_check_true
private theorem target101475 : target (flat 101475) = 43819 := of_decide_eq_true (by kernel_check_true)

private theorem move101476 : moveTest 101476 = true := by kernel_check_true
private theorem target101476 : target (flat 101476) = 43820 := of_decide_eq_true (by kernel_check_true)

private theorem move101477 : moveTest 101477 = true := by kernel_check_true
private theorem target101477 : target (flat 101477) = 43825 := of_decide_eq_true (by kernel_check_true)

private theorem move101478 : moveTest 101478 = true := by kernel_check_true
private theorem target101478 : target (flat 101478) = 43824 := of_decide_eq_true (by kernel_check_true)

private theorem move101479 : moveTest 101479 = true := by kernel_check_true
private theorem target101479 : target (flat 101479) = 43826 := of_decide_eq_true (by kernel_check_true)

private theorem move101480 : moveTest 101480 = true := by kernel_check_true
private theorem target101480 : target (flat 101480) = 43826 := of_decide_eq_true (by kernel_check_true)

private theorem move101481 : moveTest 101481 = true := by kernel_check_true
private theorem target101481 : target (flat 101481) = 43825 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 101474 ≤ a) (hi : a < 101482) :
    CheckedAddress a := by
  have choice : a = 101474 ∨ a = 101475 ∨ a = 101476 ∨ a = 101477 ∨ a = 101478 ∨ a = 101479 ∨ a = 101480 ∨ a = 101481 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101474]
    exact ⟨move101474, price43830⟩
  · unfold CheckedAddress
    rw [target101475]
    exact ⟨move101475, price43819⟩
  · unfold CheckedAddress
    rw [target101476]
    exact ⟨move101476, price43820⟩
  · unfold CheckedAddress
    rw [target101477]
    exact ⟨move101477, price43825⟩
  · unfold CheckedAddress
    rw [target101478]
    exact ⟨move101478, price43824⟩
  · unfold CheckedAddress
    rw [target101479]
    exact ⟨move101479, price43826⟩
  · unfold CheckedAddress
    rw [target101480]
    exact ⟨move101480, price43826⟩
  · unfold CheckedAddress
    rw [target101481]
    exact ⟨move101481, price43825⟩

end Levine.RankThreeLowCharts.Chart918
