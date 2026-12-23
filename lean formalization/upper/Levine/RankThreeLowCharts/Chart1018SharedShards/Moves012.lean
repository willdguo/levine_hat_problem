import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104288 : moveTest 104288 = true := by kernel_check_true
private theorem target104288 : target (flat 104288) = 45003 := of_decide_eq_true (by kernel_check_true)

private theorem move104289 : moveTest 104289 = true := by kernel_check_true
private theorem target104289 : target (flat 104289) = 45005 := of_decide_eq_true (by kernel_check_true)

private theorem move104290 : moveTest 104290 = true := by kernel_check_true
private theorem target104290 : target (flat 104290) = 44975 := of_decide_eq_true (by kernel_check_true)

private theorem move104291 : moveTest 104291 = true := by kernel_check_true
private theorem target104291 : target (flat 104291) = 44976 := of_decide_eq_true (by kernel_check_true)

private theorem move104292 : moveTest 104292 = true := by kernel_check_true
private theorem target104292 : target (flat 104292) = 45019 := of_decide_eq_true (by kernel_check_true)

private theorem move104293 : moveTest 104293 = true := by kernel_check_true
private theorem target104293 : target (flat 104293) = 44974 := of_decide_eq_true (by kernel_check_true)

private theorem move104294 : moveTest 104294 = true := by kernel_check_true
private theorem target104294 : target (flat 104294) = 45018 := of_decide_eq_true (by kernel_check_true)

private theorem move104295 : moveTest 104295 = true := by kernel_check_true
private theorem target104295 : target (flat 104295) = 45019 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 104288 ≤ a) (hi : a < 104296) :
    CheckedAddress a := by
  have choice : a = 104288 ∨ a = 104289 ∨ a = 104290 ∨ a = 104291 ∨ a = 104292 ∨ a = 104293 ∨ a = 104294 ∨ a = 104295 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104288]
    exact ⟨move104288, price45003⟩
  · unfold CheckedAddress
    rw [target104289]
    exact ⟨move104289, price45005⟩
  · unfold CheckedAddress
    rw [target104290]
    exact ⟨move104290, price44975⟩
  · unfold CheckedAddress
    rw [target104291]
    exact ⟨move104291, price44976⟩
  · unfold CheckedAddress
    rw [target104292]
    exact ⟨move104292, price45019⟩
  · unfold CheckedAddress
    rw [target104293]
    exact ⟨move104293, price44974⟩
  · unfold CheckedAddress
    rw [target104294]
    exact ⟨move104294, price45018⟩
  · unfold CheckedAddress
    rw [target104295]
    exact ⟨move104295, price45019⟩

end Levine.RankThreeLowCharts.Chart1018
