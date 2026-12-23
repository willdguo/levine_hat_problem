import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67258 : moveTest 67258 = true := by kernel_check_true
private theorem target67258 : target (flat 67258) = 23775 := of_decide_eq_true (by kernel_check_true)

private theorem move67259 : moveTest 67259 = true := by kernel_check_true
private theorem target67259 : target (flat 67259) = 23786 := of_decide_eq_true (by kernel_check_true)

private theorem move67260 : moveTest 67260 = true := by kernel_check_true
private theorem target67260 : target (flat 67260) = 23788 := of_decide_eq_true (by kernel_check_true)

private theorem move67261 : moveTest 67261 = true := by kernel_check_true
private theorem target67261 : target (flat 67261) = 23792 := of_decide_eq_true (by kernel_check_true)

private theorem move67262 : moveTest 67262 = true := by kernel_check_true
private theorem target67262 : target (flat 67262) = 23772 := of_decide_eq_true (by kernel_check_true)

private theorem move67263 : moveTest 67263 = true := by kernel_check_true
private theorem target67263 : target (flat 67263) = 23758 := of_decide_eq_true (by kernel_check_true)

private theorem move67264 : moveTest 67264 = true := by kernel_check_true
private theorem target67264 : target (flat 67264) = 23769 := of_decide_eq_true (by kernel_check_true)

private theorem move67265 : moveTest 67265 = true := by kernel_check_true
private theorem target67265 : target (flat 67265) = 23763 := of_decide_eq_true (by kernel_check_true)

private theorem move67266 : moveTest 67266 = true := by kernel_check_true
private theorem target67266 : target (flat 67266) = 23790 := of_decide_eq_true (by kernel_check_true)

private theorem move67267 : moveTest 67267 = true := by kernel_check_true
private theorem target67267 : target (flat 67267) = 23783 := of_decide_eq_true (by kernel_check_true)

private theorem move67268 : moveTest 67268 = true := by kernel_check_true
private theorem target67268 : target (flat 67268) = 23762 := of_decide_eq_true (by kernel_check_true)

private theorem move67269 : moveTest 67269 = true := by kernel_check_true
private theorem target67269 : target (flat 67269) = 23768 := of_decide_eq_true (by kernel_check_true)

private theorem move67270 : moveTest 67270 = true := by kernel_check_true
private theorem target67270 : target (flat 67270) = 23780 := of_decide_eq_true (by kernel_check_true)

private theorem move67271 : moveTest 67271 = true := by kernel_check_true
private theorem target67271 : target (flat 67271) = 23757 := of_decide_eq_true (by kernel_check_true)

private theorem move67272 : moveTest 67272 = true := by kernel_check_true
private theorem target67272 : target (flat 67272) = 23750 := of_decide_eq_true (by kernel_check_true)

private theorem move67273 : moveTest 67273 = true := by kernel_check_true
private theorem target67273 : target (flat 67273) = 23765 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 67258 ≤ a) (hi : a < 67274) :
    CheckedAddress a := by
  have choice : a = 67258 ∨ a = 67259 ∨ a = 67260 ∨ a = 67261 ∨ a = 67262 ∨ a = 67263 ∨ a = 67264 ∨ a = 67265 ∨ a = 67266 ∨ a = 67267 ∨ a = 67268 ∨ a = 67269 ∨ a = 67270 ∨ a = 67271 ∨ a = 67272 ∨ a = 67273 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67258]
    exact ⟨move67258, price23775⟩
  · unfold CheckedAddress
    rw [target67259]
    exact ⟨move67259, price23786⟩
  · unfold CheckedAddress
    rw [target67260]
    exact ⟨move67260, price23788⟩
  · unfold CheckedAddress
    rw [target67261]
    exact ⟨move67261, price23792⟩
  · unfold CheckedAddress
    rw [target67262]
    exact ⟨move67262, price23772⟩
  · unfold CheckedAddress
    rw [target67263]
    exact ⟨move67263, price23758⟩
  · unfold CheckedAddress
    rw [target67264]
    exact ⟨move67264, price23769⟩
  · unfold CheckedAddress
    rw [target67265]
    exact ⟨move67265, price23763⟩
  · unfold CheckedAddress
    rw [target67266]
    exact ⟨move67266, price23790⟩
  · unfold CheckedAddress
    rw [target67267]
    exact ⟨move67267, price23783⟩
  · unfold CheckedAddress
    rw [target67268]
    exact ⟨move67268, price23762⟩
  · unfold CheckedAddress
    rw [target67269]
    exact ⟨move67269, price23768⟩
  · unfold CheckedAddress
    rw [target67270]
    exact ⟨move67270, price23780⟩
  · unfold CheckedAddress
    rw [target67271]
    exact ⟨move67271, price23757⟩
  · unfold CheckedAddress
    rw [target67272]
    exact ⟨move67272, price23750⟩
  · unfold CheckedAddress
    rw [target67273]
    exact ⟨move67273, price23765⟩

end Levine.RankThreeLowCharts.Chart405
