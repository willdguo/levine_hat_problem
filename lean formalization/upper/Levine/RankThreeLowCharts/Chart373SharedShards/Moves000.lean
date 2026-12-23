import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65363 : moveTest 65363 = true := by kernel_check_true
private theorem target65363 : target (flat 65363) = 22654 := of_decide_eq_true (by kernel_check_true)

private theorem move65364 : moveTest 65364 = true := by kernel_check_true
private theorem target65364 : target (flat 65364) = 22654 := of_decide_eq_true (by kernel_check_true)

private theorem move65365 : moveTest 65365 = true := by kernel_check_true
private theorem target65365 : target (flat 65365) = 22590 := of_decide_eq_true (by kernel_check_true)

private theorem move65366 : moveTest 65366 = true := by kernel_check_true
private theorem target65366 : target (flat 65366) = 22594 := of_decide_eq_true (by kernel_check_true)

private theorem move65367 : moveTest 65367 = true := by kernel_check_true
private theorem target65367 : target (flat 65367) = 22611 := of_decide_eq_true (by kernel_check_true)

private theorem move65368 : moveTest 65368 = true := by kernel_check_true
private theorem target65368 : target (flat 65368) = 22610 := of_decide_eq_true (by kernel_check_true)

private theorem move65369 : moveTest 65369 = true := by kernel_check_true
private theorem target65369 : target (flat 65369) = 22604 := of_decide_eq_true (by kernel_check_true)

private theorem move65370 : moveTest 65370 = true := by kernel_check_true
private theorem target65370 : target (flat 65370) = 22614 := of_decide_eq_true (by kernel_check_true)

private theorem move65371 : moveTest 65371 = true := by kernel_check_true
private theorem target65371 : target (flat 65371) = 22602 := of_decide_eq_true (by kernel_check_true)

private theorem move65372 : moveTest 65372 = true := by kernel_check_true
private theorem target65372 : target (flat 65372) = 22626 := of_decide_eq_true (by kernel_check_true)

private theorem move65373 : moveTest 65373 = true := by kernel_check_true
private theorem target65373 : target (flat 65373) = 22623 := of_decide_eq_true (by kernel_check_true)

private theorem move65374 : moveTest 65374 = true := by kernel_check_true
private theorem target65374 : target (flat 65374) = 22646 := of_decide_eq_true (by kernel_check_true)

private theorem move65375 : moveTest 65375 = true := by kernel_check_true
private theorem target65375 : target (flat 65375) = 22636 := of_decide_eq_true (by kernel_check_true)

private theorem move65376 : moveTest 65376 = true := by kernel_check_true
private theorem target65376 : target (flat 65376) = 22650 := of_decide_eq_true (by kernel_check_true)

private theorem move65377 : moveTest 65377 = true := by kernel_check_true
private theorem target65377 : target (flat 65377) = 22638 := of_decide_eq_true (by kernel_check_true)

private theorem move65378 : moveTest 65378 = true := by kernel_check_true
private theorem target65378 : target (flat 65378) = 22600 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 65363 ≤ a) (hi : a < 65379) :
    CheckedAddress a := by
  have choice : a = 65363 ∨ a = 65364 ∨ a = 65365 ∨ a = 65366 ∨ a = 65367 ∨ a = 65368 ∨ a = 65369 ∨ a = 65370 ∨ a = 65371 ∨ a = 65372 ∨ a = 65373 ∨ a = 65374 ∨ a = 65375 ∨ a = 65376 ∨ a = 65377 ∨ a = 65378 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65363]
    exact ⟨move65363, price22654⟩
  · unfold CheckedAddress
    rw [target65364]
    exact ⟨move65364, price22654⟩
  · unfold CheckedAddress
    rw [target65365]
    exact ⟨move65365, price22590⟩
  · unfold CheckedAddress
    rw [target65366]
    exact ⟨move65366, price22594⟩
  · unfold CheckedAddress
    rw [target65367]
    exact ⟨move65367, price22611⟩
  · unfold CheckedAddress
    rw [target65368]
    exact ⟨move65368, price22610⟩
  · unfold CheckedAddress
    rw [target65369]
    exact ⟨move65369, price22604⟩
  · unfold CheckedAddress
    rw [target65370]
    exact ⟨move65370, price22614⟩
  · unfold CheckedAddress
    rw [target65371]
    exact ⟨move65371, price22602⟩
  · unfold CheckedAddress
    rw [target65372]
    exact ⟨move65372, price22626⟩
  · unfold CheckedAddress
    rw [target65373]
    exact ⟨move65373, price22623⟩
  · unfold CheckedAddress
    rw [target65374]
    exact ⟨move65374, price22646⟩
  · unfold CheckedAddress
    rw [target65375]
    exact ⟨move65375, price22636⟩
  · unfold CheckedAddress
    rw [target65376]
    exact ⟨move65376, price22650⟩
  · unfold CheckedAddress
    rw [target65377]
    exact ⟨move65377, price22638⟩
  · unfold CheckedAddress
    rw [target65378]
    exact ⟨move65378, price22600⟩

end Levine.RankThreeLowCharts.Chart373
