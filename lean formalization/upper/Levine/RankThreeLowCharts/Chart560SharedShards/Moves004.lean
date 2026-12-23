import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84123 : moveTest 84123 = true := by kernel_check_true
private theorem target84123 : target (flat 84123) = 33164 := of_decide_eq_true (by kernel_check_true)

private theorem move84124 : moveTest 84124 = true := by kernel_check_true
private theorem target84124 : target (flat 84124) = 33148 := of_decide_eq_true (by kernel_check_true)

private theorem move84125 : moveTest 84125 = true := by kernel_check_true
private theorem target84125 : target (flat 84125) = 33166 := of_decide_eq_true (by kernel_check_true)

private theorem move84126 : moveTest 84126 = true := by kernel_check_true
private theorem target84126 : target (flat 84126) = 33167 := of_decide_eq_true (by kernel_check_true)

private theorem move84127 : moveTest 84127 = true := by kernel_check_true
private theorem target84127 : target (flat 84127) = 33168 := of_decide_eq_true (by kernel_check_true)

private theorem move84128 : moveTest 84128 = true := by kernel_check_true
private theorem target84128 : target (flat 84128) = 33169 := of_decide_eq_true (by kernel_check_true)

private theorem move84129 : moveTest 84129 = true := by kernel_check_true
private theorem target84129 : target (flat 84129) = 33170 := of_decide_eq_true (by kernel_check_true)

private theorem move84130 : moveTest 84130 = true := by kernel_check_true
private theorem target84130 : target (flat 84130) = 33150 := of_decide_eq_true (by kernel_check_true)

private theorem move84131 : moveTest 84131 = true := by kernel_check_true
private theorem target84131 : target (flat 84131) = 33197 := of_decide_eq_true (by kernel_check_true)

private theorem move84132 : moveTest 84132 = true := by kernel_check_true
private theorem target84132 : target (flat 84132) = 33199 := of_decide_eq_true (by kernel_check_true)

private theorem move84133 : moveTest 84133 = true := by kernel_check_true
private theorem target84133 : target (flat 84133) = 33218 := of_decide_eq_true (by kernel_check_true)

private theorem move84134 : moveTest 84134 = true := by kernel_check_true
private theorem target84134 : target (flat 84134) = 33200 := of_decide_eq_true (by kernel_check_true)

private theorem move84135 : moveTest 84135 = true := by kernel_check_true
private theorem target84135 : target (flat 84135) = 33171 := of_decide_eq_true (by kernel_check_true)

private theorem move84136 : moveTest 84136 = true := by kernel_check_true
private theorem target84136 : target (flat 84136) = 33215 := of_decide_eq_true (by kernel_check_true)

private theorem move84137 : moveTest 84137 = true := by kernel_check_true
private theorem target84137 : target (flat 84137) = 33152 := of_decide_eq_true (by kernel_check_true)

private theorem move84138 : moveTest 84138 = true := by kernel_check_true
private theorem target84138 : target (flat 84138) = 33216 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 84123 ≤ a) (hi : a < 84139) :
    CheckedAddress a := by
  have choice : a = 84123 ∨ a = 84124 ∨ a = 84125 ∨ a = 84126 ∨ a = 84127 ∨ a = 84128 ∨ a = 84129 ∨ a = 84130 ∨ a = 84131 ∨ a = 84132 ∨ a = 84133 ∨ a = 84134 ∨ a = 84135 ∨ a = 84136 ∨ a = 84137 ∨ a = 84138 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84123]
    exact ⟨move84123, price33164⟩
  · unfold CheckedAddress
    rw [target84124]
    exact ⟨move84124, price33148⟩
  · unfold CheckedAddress
    rw [target84125]
    exact ⟨move84125, price33166⟩
  · unfold CheckedAddress
    rw [target84126]
    exact ⟨move84126, price33167⟩
  · unfold CheckedAddress
    rw [target84127]
    exact ⟨move84127, price33168⟩
  · unfold CheckedAddress
    rw [target84128]
    exact ⟨move84128, price33169⟩
  · unfold CheckedAddress
    rw [target84129]
    exact ⟨move84129, price33170⟩
  · unfold CheckedAddress
    rw [target84130]
    exact ⟨move84130, price33150⟩
  · unfold CheckedAddress
    rw [target84131]
    exact ⟨move84131, price33197⟩
  · unfold CheckedAddress
    rw [target84132]
    exact ⟨move84132, price33199⟩
  · unfold CheckedAddress
    rw [target84133]
    exact ⟨move84133, price33218⟩
  · unfold CheckedAddress
    rw [target84134]
    exact ⟨move84134, price33200⟩
  · unfold CheckedAddress
    rw [target84135]
    exact ⟨move84135, price33171⟩
  · unfold CheckedAddress
    rw [target84136]
    exact ⟨move84136, price33215⟩
  · unfold CheckedAddress
    rw [target84137]
    exact ⟨move84137, price33152⟩
  · unfold CheckedAddress
    rw [target84138]
    exact ⟨move84138, price33216⟩

end Levine.RankThreeLowCharts.Chart560
