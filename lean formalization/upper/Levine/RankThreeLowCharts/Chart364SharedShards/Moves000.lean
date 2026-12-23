import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62525 : moveTest 62525 = true := by kernel_check_true
private theorem target62525 : target (flat 62525) = 21226 := of_decide_eq_true (by kernel_check_true)

private theorem move62526 : moveTest 62526 = true := by kernel_check_true
private theorem target62526 : target (flat 62526) = 21199 := of_decide_eq_true (by kernel_check_true)

private theorem move62527 : moveTest 62527 = true := by kernel_check_true
private theorem target62527 : target (flat 62527) = 21217 := of_decide_eq_true (by kernel_check_true)

private theorem move62528 : moveTest 62528 = true := by kernel_check_true
private theorem target62528 : target (flat 62528) = 21196 := of_decide_eq_true (by kernel_check_true)

private theorem move62529 : moveTest 62529 = true := by kernel_check_true
private theorem target62529 : target (flat 62529) = 21226 := of_decide_eq_true (by kernel_check_true)

private theorem move62530 : moveTest 62530 = true := by kernel_check_true
private theorem target62530 : target (flat 62530) = 21199 := of_decide_eq_true (by kernel_check_true)

private theorem move62531 : moveTest 62531 = true := by kernel_check_true
private theorem target62531 : target (flat 62531) = 21217 := of_decide_eq_true (by kernel_check_true)

private theorem move62532 : moveTest 62532 = true := by kernel_check_true
private theorem target62532 : target (flat 62532) = 21196 := of_decide_eq_true (by kernel_check_true)

private theorem move62533 : moveTest 62533 = true := by kernel_check_true
private theorem target62533 : target (flat 62533) = 21225 := of_decide_eq_true (by kernel_check_true)

private theorem move62534 : moveTest 62534 = true := by kernel_check_true
private theorem target62534 : target (flat 62534) = 21209 := of_decide_eq_true (by kernel_check_true)

private theorem move62535 : moveTest 62535 = true := by kernel_check_true
private theorem target62535 : target (flat 62535) = 21221 := of_decide_eq_true (by kernel_check_true)

private theorem move62536 : moveTest 62536 = true := by kernel_check_true
private theorem target62536 : target (flat 62536) = 21206 := of_decide_eq_true (by kernel_check_true)

private theorem move62537 : moveTest 62537 = true := by kernel_check_true
private theorem target62537 : target (flat 62537) = 21225 := of_decide_eq_true (by kernel_check_true)

private theorem move62538 : moveTest 62538 = true := by kernel_check_true
private theorem target62538 : target (flat 62538) = 21209 := of_decide_eq_true (by kernel_check_true)

private theorem move62539 : moveTest 62539 = true := by kernel_check_true
private theorem target62539 : target (flat 62539) = 21221 := of_decide_eq_true (by kernel_check_true)

private theorem move62540 : moveTest 62540 = true := by kernel_check_true
private theorem target62540 : target (flat 62540) = 21206 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 62525 ≤ a) (hi : a < 62541) :
    CheckedAddress a := by
  have choice : a = 62525 ∨ a = 62526 ∨ a = 62527 ∨ a = 62528 ∨ a = 62529 ∨ a = 62530 ∨ a = 62531 ∨ a = 62532 ∨ a = 62533 ∨ a = 62534 ∨ a = 62535 ∨ a = 62536 ∨ a = 62537 ∨ a = 62538 ∨ a = 62539 ∨ a = 62540 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62525]
    exact ⟨move62525, price21226⟩
  · unfold CheckedAddress
    rw [target62526]
    exact ⟨move62526, price21199⟩
  · unfold CheckedAddress
    rw [target62527]
    exact ⟨move62527, price21217⟩
  · unfold CheckedAddress
    rw [target62528]
    exact ⟨move62528, price21196⟩
  · unfold CheckedAddress
    rw [target62529]
    exact ⟨move62529, price21226⟩
  · unfold CheckedAddress
    rw [target62530]
    exact ⟨move62530, price21199⟩
  · unfold CheckedAddress
    rw [target62531]
    exact ⟨move62531, price21217⟩
  · unfold CheckedAddress
    rw [target62532]
    exact ⟨move62532, price21196⟩
  · unfold CheckedAddress
    rw [target62533]
    exact ⟨move62533, price21225⟩
  · unfold CheckedAddress
    rw [target62534]
    exact ⟨move62534, price21209⟩
  · unfold CheckedAddress
    rw [target62535]
    exact ⟨move62535, price21221⟩
  · unfold CheckedAddress
    rw [target62536]
    exact ⟨move62536, price21206⟩
  · unfold CheckedAddress
    rw [target62537]
    exact ⟨move62537, price21225⟩
  · unfold CheckedAddress
    rw [target62538]
    exact ⟨move62538, price21209⟩
  · unfold CheckedAddress
    rw [target62539]
    exact ⟨move62539, price21221⟩
  · unfold CheckedAddress
    rw [target62540]
    exact ⟨move62540, price21206⟩

end Levine.RankThreeLowCharts.Chart364
