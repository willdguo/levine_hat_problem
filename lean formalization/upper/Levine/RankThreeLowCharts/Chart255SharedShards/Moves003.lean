import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51124 : moveTest 51124 = true := by kernel_check_true
private theorem target51124 : target (flat 51124) = 17540 := of_decide_eq_true (by kernel_check_true)

private theorem move51125 : moveTest 51125 = true := by kernel_check_true
private theorem target51125 : target (flat 51125) = 17537 := of_decide_eq_true (by kernel_check_true)

private theorem move51126 : moveTest 51126 = true := by kernel_check_true
private theorem target51126 : target (flat 51126) = 17475 := of_decide_eq_true (by kernel_check_true)

private theorem move51127 : moveTest 51127 = true := by kernel_check_true
private theorem target51127 : target (flat 51127) = 17509 := of_decide_eq_true (by kernel_check_true)

private theorem move51128 : moveTest 51128 = true := by kernel_check_true
private theorem target51128 : target (flat 51128) = 17498 := of_decide_eq_true (by kernel_check_true)

private theorem move51129 : moveTest 51129 = true := by kernel_check_true
private theorem target51129 : target (flat 51129) = 17473 := of_decide_eq_true (by kernel_check_true)

private theorem move51130 : moveTest 51130 = true := by kernel_check_true
private theorem target51130 : target (flat 51130) = 17478 := of_decide_eq_true (by kernel_check_true)

private theorem move51131 : moveTest 51131 = true := by kernel_check_true
private theorem target51131 : target (flat 51131) = 17505 := of_decide_eq_true (by kernel_check_true)

private theorem move51132 : moveTest 51132 = true := by kernel_check_true
private theorem target51132 : target (flat 51132) = 17490 := of_decide_eq_true (by kernel_check_true)

private theorem move51133 : moveTest 51133 = true := by kernel_check_true
private theorem target51133 : target (flat 51133) = 17500 := of_decide_eq_true (by kernel_check_true)

private theorem move51134 : moveTest 51134 = true := by kernel_check_true
private theorem target51134 : target (flat 51134) = 17485 := of_decide_eq_true (by kernel_check_true)

private theorem move51135 : moveTest 51135 = true := by kernel_check_true
private theorem target51135 : target (flat 51135) = 17541 := of_decide_eq_true (by kernel_check_true)

private theorem move51136 : moveTest 51136 = true := by kernel_check_true
private theorem target51136 : target (flat 51136) = 17533 := of_decide_eq_true (by kernel_check_true)

private theorem move51137 : moveTest 51137 = true := by kernel_check_true
private theorem target51137 : target (flat 51137) = 17491 := of_decide_eq_true (by kernel_check_true)

private theorem move51138 : moveTest 51138 = true := by kernel_check_true
private theorem target51138 : target (flat 51138) = 17516 := of_decide_eq_true (by kernel_check_true)

private theorem move51139 : moveTest 51139 = true := by kernel_check_true
private theorem target51139 : target (flat 51139) = 17502 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 51124 ≤ a) (hi : a < 51140) :
    CheckedAddress a := by
  have choice : a = 51124 ∨ a = 51125 ∨ a = 51126 ∨ a = 51127 ∨ a = 51128 ∨ a = 51129 ∨ a = 51130 ∨ a = 51131 ∨ a = 51132 ∨ a = 51133 ∨ a = 51134 ∨ a = 51135 ∨ a = 51136 ∨ a = 51137 ∨ a = 51138 ∨ a = 51139 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51124]
    exact ⟨move51124, price17540⟩
  · unfold CheckedAddress
    rw [target51125]
    exact ⟨move51125, price17537⟩
  · unfold CheckedAddress
    rw [target51126]
    exact ⟨move51126, price17475⟩
  · unfold CheckedAddress
    rw [target51127]
    exact ⟨move51127, price17509⟩
  · unfold CheckedAddress
    rw [target51128]
    exact ⟨move51128, price17498⟩
  · unfold CheckedAddress
    rw [target51129]
    exact ⟨move51129, price17473⟩
  · unfold CheckedAddress
    rw [target51130]
    exact ⟨move51130, price17478⟩
  · unfold CheckedAddress
    rw [target51131]
    exact ⟨move51131, price17505⟩
  · unfold CheckedAddress
    rw [target51132]
    exact ⟨move51132, price17490⟩
  · unfold CheckedAddress
    rw [target51133]
    exact ⟨move51133, price17500⟩
  · unfold CheckedAddress
    rw [target51134]
    exact ⟨move51134, price17485⟩
  · unfold CheckedAddress
    rw [target51135]
    exact ⟨move51135, price17541⟩
  · unfold CheckedAddress
    rw [target51136]
    exact ⟨move51136, price17533⟩
  · unfold CheckedAddress
    rw [target51137]
    exact ⟨move51137, price17491⟩
  · unfold CheckedAddress
    rw [target51138]
    exact ⟨move51138, price17516⟩
  · unfold CheckedAddress
    rw [target51139]
    exact ⟨move51139, price17502⟩

end Levine.RankThreeLowCharts.Chart255
