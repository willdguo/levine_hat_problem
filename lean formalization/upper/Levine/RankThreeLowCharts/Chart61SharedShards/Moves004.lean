import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27257 : moveTest 27257 = true := by kernel_check_true
private theorem target27257 : target (flat 27257) = 6547 := of_decide_eq_true (by kernel_check_true)

private theorem move27258 : moveTest 27258 = true := by kernel_check_true
private theorem target27258 : target (flat 27258) = 6489 := of_decide_eq_true (by kernel_check_true)

private theorem move27259 : moveTest 27259 = true := by kernel_check_true
private theorem target27259 : target (flat 27259) = 6534 := of_decide_eq_true (by kernel_check_true)

private theorem move27260 : moveTest 27260 = true := by kernel_check_true
private theorem target27260 : target (flat 27260) = 6476 := of_decide_eq_true (by kernel_check_true)

private theorem move27261 : moveTest 27261 = true := by kernel_check_true
private theorem target27261 : target (flat 27261) = 6521 := of_decide_eq_true (by kernel_check_true)

private theorem move27262 : moveTest 27262 = true := by kernel_check_true
private theorem target27262 : target (flat 27262) = 6497 := of_decide_eq_true (by kernel_check_true)

private theorem move27263 : moveTest 27263 = true := by kernel_check_true
private theorem target27263 : target (flat 27263) = 6514 := of_decide_eq_true (by kernel_check_true)

private theorem move27264 : moveTest 27264 = true := by kernel_check_true
private theorem target27264 : target (flat 27264) = 6509 := of_decide_eq_true (by kernel_check_true)

private theorem move27265 : moveTest 27265 = true := by kernel_check_true
private theorem target27265 : target (flat 27265) = 6544 := of_decide_eq_true (by kernel_check_true)

private theorem move27266 : moveTest 27266 = true := by kernel_check_true
private theorem target27266 : target (flat 27266) = 6481 := of_decide_eq_true (by kernel_check_true)

private theorem move27267 : moveTest 27267 = true := by kernel_check_true
private theorem target27267 : target (flat 27267) = 6526 := of_decide_eq_true (by kernel_check_true)

private theorem move27268 : moveTest 27268 = true := by kernel_check_true
private theorem target27268 : target (flat 27268) = 6518 := of_decide_eq_true (by kernel_check_true)

private theorem move27269 : moveTest 27269 = true := by kernel_check_true
private theorem target27269 : target (flat 27269) = 6549 := of_decide_eq_true (by kernel_check_true)

private theorem move27270 : moveTest 27270 = true := by kernel_check_true
private theorem target27270 : target (flat 27270) = 6515 := of_decide_eq_true (by kernel_check_true)

private theorem move27271 : moveTest 27271 = true := by kernel_check_true
private theorem target27271 : target (flat 27271) = 6482 := of_decide_eq_true (by kernel_check_true)

private theorem move27272 : moveTest 27272 = true := by kernel_check_true
private theorem target27272 : target (flat 27272) = 6527 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 27257 ≤ a) (hi : a < 27273) :
    CheckedAddress a := by
  have choice : a = 27257 ∨ a = 27258 ∨ a = 27259 ∨ a = 27260 ∨ a = 27261 ∨ a = 27262 ∨ a = 27263 ∨ a = 27264 ∨ a = 27265 ∨ a = 27266 ∨ a = 27267 ∨ a = 27268 ∨ a = 27269 ∨ a = 27270 ∨ a = 27271 ∨ a = 27272 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27257]
    exact ⟨move27257, price6547⟩
  · unfold CheckedAddress
    rw [target27258]
    exact ⟨move27258, price6489⟩
  · unfold CheckedAddress
    rw [target27259]
    exact ⟨move27259, price6534⟩
  · unfold CheckedAddress
    rw [target27260]
    exact ⟨move27260, price6476⟩
  · unfold CheckedAddress
    rw [target27261]
    exact ⟨move27261, price6521⟩
  · unfold CheckedAddress
    rw [target27262]
    exact ⟨move27262, price6497⟩
  · unfold CheckedAddress
    rw [target27263]
    exact ⟨move27263, price6514⟩
  · unfold CheckedAddress
    rw [target27264]
    exact ⟨move27264, price6509⟩
  · unfold CheckedAddress
    rw [target27265]
    exact ⟨move27265, price6544⟩
  · unfold CheckedAddress
    rw [target27266]
    exact ⟨move27266, price6481⟩
  · unfold CheckedAddress
    rw [target27267]
    exact ⟨move27267, price6526⟩
  · unfold CheckedAddress
    rw [target27268]
    exact ⟨move27268, price6518⟩
  · unfold CheckedAddress
    rw [target27269]
    exact ⟨move27269, price6549⟩
  · unfold CheckedAddress
    rw [target27270]
    exact ⟨move27270, price6515⟩
  · unfold CheckedAddress
    rw [target27271]
    exact ⟨move27271, price6482⟩
  · unfold CheckedAddress
    rw [target27272]
    exact ⟨move27272, price6527⟩

end Levine.RankThreeLowCharts.Chart61
