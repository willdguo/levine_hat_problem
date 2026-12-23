import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57489 : moveTest 57489 = true := by kernel_check_true
private theorem target57489 : target (flat 57489) = 19029 := of_decide_eq_true (by kernel_check_true)

private theorem move57490 : moveTest 57490 = true := by kernel_check_true
private theorem target57490 : target (flat 57490) = 19045 := of_decide_eq_true (by kernel_check_true)

private theorem move57491 : moveTest 57491 = true := by kernel_check_true
private theorem target57491 : target (flat 57491) = 19029 := of_decide_eq_true (by kernel_check_true)

private theorem move57492 : moveTest 57492 = true := by kernel_check_true
private theorem target57492 : target (flat 57492) = 19045 := of_decide_eq_true (by kernel_check_true)

private theorem move57493 : moveTest 57493 = true := by kernel_check_true
private theorem target57493 : target (flat 57493) = 19037 := of_decide_eq_true (by kernel_check_true)

private theorem move57494 : moveTest 57494 = true := by kernel_check_true
private theorem target57494 : target (flat 57494) = 19037 := of_decide_eq_true (by kernel_check_true)

private theorem move57495 : moveTest 57495 = true := by kernel_check_true
private theorem target57495 : target (flat 57495) = 19029 := of_decide_eq_true (by kernel_check_true)

private theorem move57496 : moveTest 57496 = true := by kernel_check_true
private theorem target57496 : target (flat 57496) = 19037 := of_decide_eq_true (by kernel_check_true)

private theorem move57497 : moveTest 57497 = true := by kernel_check_true
private theorem target57497 : target (flat 57497) = 19029 := of_decide_eq_true (by kernel_check_true)

private theorem move57498 : moveTest 57498 = true := by kernel_check_true
private theorem target57498 : target (flat 57498) = 19037 := of_decide_eq_true (by kernel_check_true)

private theorem move57499 : moveTest 57499 = true := by kernel_check_true
private theorem target57499 : target (flat 57499) = 19045 := of_decide_eq_true (by kernel_check_true)

private theorem move57500 : moveTest 57500 = true := by kernel_check_true
private theorem target57500 : target (flat 57500) = 19045 := of_decide_eq_true (by kernel_check_true)

private theorem move57501 : moveTest 57501 = true := by kernel_check_true
private theorem target57501 : target (flat 57501) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57502 : moveTest 57502 = true := by kernel_check_true
private theorem target57502 : target (flat 57502) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57503 : moveTest 57503 = true := by kernel_check_true
private theorem target57503 : target (flat 57503) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57504 : moveTest 57504 = true := by kernel_check_true
private theorem target57504 : target (flat 57504) = 19077 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 57489 ≤ a) (hi : a < 57505) :
    CheckedAddress a := by
  have choice : a = 57489 ∨ a = 57490 ∨ a = 57491 ∨ a = 57492 ∨ a = 57493 ∨ a = 57494 ∨ a = 57495 ∨ a = 57496 ∨ a = 57497 ∨ a = 57498 ∨ a = 57499 ∨ a = 57500 ∨ a = 57501 ∨ a = 57502 ∨ a = 57503 ∨ a = 57504 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57489]
    exact ⟨move57489, price19029⟩
  · unfold CheckedAddress
    rw [target57490]
    exact ⟨move57490, price19045⟩
  · unfold CheckedAddress
    rw [target57491]
    exact ⟨move57491, price19029⟩
  · unfold CheckedAddress
    rw [target57492]
    exact ⟨move57492, price19045⟩
  · unfold CheckedAddress
    rw [target57493]
    exact ⟨move57493, price19037⟩
  · unfold CheckedAddress
    rw [target57494]
    exact ⟨move57494, price19037⟩
  · unfold CheckedAddress
    rw [target57495]
    exact ⟨move57495, price19029⟩
  · unfold CheckedAddress
    rw [target57496]
    exact ⟨move57496, price19037⟩
  · unfold CheckedAddress
    rw [target57497]
    exact ⟨move57497, price19029⟩
  · unfold CheckedAddress
    rw [target57498]
    exact ⟨move57498, price19037⟩
  · unfold CheckedAddress
    rw [target57499]
    exact ⟨move57499, price19045⟩
  · unfold CheckedAddress
    rw [target57500]
    exact ⟨move57500, price19045⟩
  · unfold CheckedAddress
    rw [target57501]
    exact ⟨move57501, price19079⟩
  · unfold CheckedAddress
    rw [target57502]
    exact ⟨move57502, price19079⟩
  · unfold CheckedAddress
    rw [target57503]
    exact ⟨move57503, price19077⟩
  · unfold CheckedAddress
    rw [target57504]
    exact ⟨move57504, price19077⟩

end Levine.RankThreeLowCharts.Chart286
