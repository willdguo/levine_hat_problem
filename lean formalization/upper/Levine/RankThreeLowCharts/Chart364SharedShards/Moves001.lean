import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62541 : moveTest 62541 = true := by kernel_check_true
private theorem target62541 : target (flat 62541) = 21197 := of_decide_eq_true (by kernel_check_true)

private theorem move62542 : moveTest 62542 = true := by kernel_check_true
private theorem target62542 : target (flat 62542) = 21215 := of_decide_eq_true (by kernel_check_true)

private theorem move62543 : moveTest 62543 = true := by kernel_check_true
private theorem target62543 : target (flat 62543) = 21207 := of_decide_eq_true (by kernel_check_true)

private theorem move62544 : moveTest 62544 = true := by kernel_check_true
private theorem target62544 : target (flat 62544) = 21219 := of_decide_eq_true (by kernel_check_true)

private theorem move62545 : moveTest 62545 = true := by kernel_check_true
private theorem target62545 : target (flat 62545) = 21193 := of_decide_eq_true (by kernel_check_true)

private theorem move62546 : moveTest 62546 = true := by kernel_check_true
private theorem target62546 : target (flat 62546) = 21203 := of_decide_eq_true (by kernel_check_true)

private theorem move62547 : moveTest 62547 = true := by kernel_check_true
private theorem target62547 : target (flat 62547) = 21194 := of_decide_eq_true (by kernel_check_true)

private theorem move62548 : moveTest 62548 = true := by kernel_check_true
private theorem target62548 : target (flat 62548) = 21204 := of_decide_eq_true (by kernel_check_true)

private theorem move62549 : moveTest 62549 = true := by kernel_check_true
private theorem target62549 : target (flat 62549) = 21197 := of_decide_eq_true (by kernel_check_true)

private theorem move62550 : moveTest 62550 = true := by kernel_check_true
private theorem target62550 : target (flat 62550) = 21215 := of_decide_eq_true (by kernel_check_true)

private theorem move62551 : moveTest 62551 = true := by kernel_check_true
private theorem target62551 : target (flat 62551) = 21207 := of_decide_eq_true (by kernel_check_true)

private theorem move62552 : moveTest 62552 = true := by kernel_check_true
private theorem target62552 : target (flat 62552) = 21219 := of_decide_eq_true (by kernel_check_true)

private theorem move62553 : moveTest 62553 = true := by kernel_check_true
private theorem target62553 : target (flat 62553) = 21193 := of_decide_eq_true (by kernel_check_true)

private theorem move62554 : moveTest 62554 = true := by kernel_check_true
private theorem target62554 : target (flat 62554) = 21203 := of_decide_eq_true (by kernel_check_true)

private theorem move62555 : moveTest 62555 = true := by kernel_check_true
private theorem target62555 : target (flat 62555) = 21194 := of_decide_eq_true (by kernel_check_true)

private theorem move62556 : moveTest 62556 = true := by kernel_check_true
private theorem target62556 : target (flat 62556) = 21204 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 62541 ≤ a) (hi : a < 62557) :
    CheckedAddress a := by
  have choice : a = 62541 ∨ a = 62542 ∨ a = 62543 ∨ a = 62544 ∨ a = 62545 ∨ a = 62546 ∨ a = 62547 ∨ a = 62548 ∨ a = 62549 ∨ a = 62550 ∨ a = 62551 ∨ a = 62552 ∨ a = 62553 ∨ a = 62554 ∨ a = 62555 ∨ a = 62556 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62541]
    exact ⟨move62541, price21197⟩
  · unfold CheckedAddress
    rw [target62542]
    exact ⟨move62542, price21215⟩
  · unfold CheckedAddress
    rw [target62543]
    exact ⟨move62543, price21207⟩
  · unfold CheckedAddress
    rw [target62544]
    exact ⟨move62544, price21219⟩
  · unfold CheckedAddress
    rw [target62545]
    exact ⟨move62545, price21193⟩
  · unfold CheckedAddress
    rw [target62546]
    exact ⟨move62546, price21203⟩
  · unfold CheckedAddress
    rw [target62547]
    exact ⟨move62547, price21194⟩
  · unfold CheckedAddress
    rw [target62548]
    exact ⟨move62548, price21204⟩
  · unfold CheckedAddress
    rw [target62549]
    exact ⟨move62549, price21197⟩
  · unfold CheckedAddress
    rw [target62550]
    exact ⟨move62550, price21215⟩
  · unfold CheckedAddress
    rw [target62551]
    exact ⟨move62551, price21207⟩
  · unfold CheckedAddress
    rw [target62552]
    exact ⟨move62552, price21219⟩
  · unfold CheckedAddress
    rw [target62553]
    exact ⟨move62553, price21193⟩
  · unfold CheckedAddress
    rw [target62554]
    exact ⟨move62554, price21203⟩
  · unfold CheckedAddress
    rw [target62555]
    exact ⟨move62555, price21194⟩
  · unfold CheckedAddress
    rw [target62556]
    exact ⟨move62556, price21204⟩

end Levine.RankThreeLowCharts.Chart364
