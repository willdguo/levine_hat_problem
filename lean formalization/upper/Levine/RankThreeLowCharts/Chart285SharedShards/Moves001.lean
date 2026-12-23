import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57335 : moveTest 57335 = true := by kernel_check_true
private theorem target57335 : target (flat 57335) = 19006 := of_decide_eq_true (by kernel_check_true)

private theorem move57336 : moveTest 57336 = true := by kernel_check_true
private theorem target57336 : target (flat 57336) = 18998 := of_decide_eq_true (by kernel_check_true)

private theorem move57337 : moveTest 57337 = true := by kernel_check_true
private theorem target57337 : target (flat 57337) = 18994 := of_decide_eq_true (by kernel_check_true)

private theorem move57338 : moveTest 57338 = true := by kernel_check_true
private theorem target57338 : target (flat 57338) = 18998 := of_decide_eq_true (by kernel_check_true)

private theorem move57339 : moveTest 57339 = true := by kernel_check_true
private theorem target57339 : target (flat 57339) = 19004 := of_decide_eq_true (by kernel_check_true)

private theorem move57340 : moveTest 57340 = true := by kernel_check_true
private theorem target57340 : target (flat 57340) = 18990 := of_decide_eq_true (by kernel_check_true)

private theorem move57341 : moveTest 57341 = true := by kernel_check_true
private theorem target57341 : target (flat 57341) = 19002 := of_decide_eq_true (by kernel_check_true)

private theorem move57342 : moveTest 57342 = true := by kernel_check_true
private theorem target57342 : target (flat 57342) = 19000 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 57335 ≤ a) (hi : a < 57343) :
    CheckedAddress a := by
  have choice : a = 57335 ∨ a = 57336 ∨ a = 57337 ∨ a = 57338 ∨ a = 57339 ∨ a = 57340 ∨ a = 57341 ∨ a = 57342 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57335]
    exact ⟨move57335, price19006⟩
  · unfold CheckedAddress
    rw [target57336]
    exact ⟨move57336, price18998⟩
  · unfold CheckedAddress
    rw [target57337]
    exact ⟨move57337, price18994⟩
  · unfold CheckedAddress
    rw [target57338]
    exact ⟨move57338, price18998⟩
  · unfold CheckedAddress
    rw [target57339]
    exact ⟨move57339, price19004⟩
  · unfold CheckedAddress
    rw [target57340]
    exact ⟨move57340, price18990⟩
  · unfold CheckedAddress
    rw [target57341]
    exact ⟨move57341, price19002⟩
  · unfold CheckedAddress
    rw [target57342]
    exact ⟨move57342, price19000⟩

end Levine.RankThreeLowCharts.Chart285
