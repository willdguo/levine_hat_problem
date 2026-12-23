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

private theorem move65443 : moveTest 65443 = true := by kernel_check_true
private theorem target65443 : target (flat 65443) = 22654 := of_decide_eq_true (by kernel_check_true)

private theorem move65444 : moveTest 65444 = true := by kernel_check_true
private theorem target65444 : target (flat 65444) = 22590 := of_decide_eq_true (by kernel_check_true)

private theorem move65445 : moveTest 65445 = true := by kernel_check_true
private theorem target65445 : target (flat 65445) = 22594 := of_decide_eq_true (by kernel_check_true)

private theorem move65446 : moveTest 65446 = true := by kernel_check_true
private theorem target65446 : target (flat 65446) = 22611 := of_decide_eq_true (by kernel_check_true)

private theorem move65447 : moveTest 65447 = true := by kernel_check_true
private theorem target65447 : target (flat 65447) = 22610 := of_decide_eq_true (by kernel_check_true)

private theorem move65448 : moveTest 65448 = true := by kernel_check_true
private theorem target65448 : target (flat 65448) = 22604 := of_decide_eq_true (by kernel_check_true)

private theorem move65449 : moveTest 65449 = true := by kernel_check_true
private theorem target65449 : target (flat 65449) = 22614 := of_decide_eq_true (by kernel_check_true)

private theorem move65450 : moveTest 65450 = true := by kernel_check_true
private theorem target65450 : target (flat 65450) = 22602 := of_decide_eq_true (by kernel_check_true)

private theorem move65451 : moveTest 65451 = true := by kernel_check_true
private theorem target65451 : target (flat 65451) = 22626 := of_decide_eq_true (by kernel_check_true)

private theorem move65452 : moveTest 65452 = true := by kernel_check_true
private theorem target65452 : target (flat 65452) = 22623 := of_decide_eq_true (by kernel_check_true)

private theorem move65453 : moveTest 65453 = true := by kernel_check_true
private theorem target65453 : target (flat 65453) = 22646 := of_decide_eq_true (by kernel_check_true)

private theorem move65454 : moveTest 65454 = true := by kernel_check_true
private theorem target65454 : target (flat 65454) = 22636 := of_decide_eq_true (by kernel_check_true)

private theorem move65455 : moveTest 65455 = true := by kernel_check_true
private theorem target65455 : target (flat 65455) = 22650 := of_decide_eq_true (by kernel_check_true)

private theorem move65456 : moveTest 65456 = true := by kernel_check_true
private theorem target65456 : target (flat 65456) = 22638 := of_decide_eq_true (by kernel_check_true)

private theorem move65457 : moveTest 65457 = true := by kernel_check_true
private theorem target65457 : target (flat 65457) = 22600 := of_decide_eq_true (by kernel_check_true)

private theorem move65458 : moveTest 65458 = true := by kernel_check_true
private theorem target65458 : target (flat 65458) = 22616 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 65443 ≤ a) (hi : a < 65459) :
    CheckedAddress a := by
  have choice : a = 65443 ∨ a = 65444 ∨ a = 65445 ∨ a = 65446 ∨ a = 65447 ∨ a = 65448 ∨ a = 65449 ∨ a = 65450 ∨ a = 65451 ∨ a = 65452 ∨ a = 65453 ∨ a = 65454 ∨ a = 65455 ∨ a = 65456 ∨ a = 65457 ∨ a = 65458 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65443]
    exact ⟨move65443, price22654⟩
  · unfold CheckedAddress
    rw [target65444]
    exact ⟨move65444, price22590⟩
  · unfold CheckedAddress
    rw [target65445]
    exact ⟨move65445, price22594⟩
  · unfold CheckedAddress
    rw [target65446]
    exact ⟨move65446, price22611⟩
  · unfold CheckedAddress
    rw [target65447]
    exact ⟨move65447, price22610⟩
  · unfold CheckedAddress
    rw [target65448]
    exact ⟨move65448, price22604⟩
  · unfold CheckedAddress
    rw [target65449]
    exact ⟨move65449, price22614⟩
  · unfold CheckedAddress
    rw [target65450]
    exact ⟨move65450, price22602⟩
  · unfold CheckedAddress
    rw [target65451]
    exact ⟨move65451, price22626⟩
  · unfold CheckedAddress
    rw [target65452]
    exact ⟨move65452, price22623⟩
  · unfold CheckedAddress
    rw [target65453]
    exact ⟨move65453, price22646⟩
  · unfold CheckedAddress
    rw [target65454]
    exact ⟨move65454, price22636⟩
  · unfold CheckedAddress
    rw [target65455]
    exact ⟨move65455, price22650⟩
  · unfold CheckedAddress
    rw [target65456]
    exact ⟨move65456, price22638⟩
  · unfold CheckedAddress
    rw [target65457]
    exact ⟨move65457, price22600⟩
  · unfold CheckedAddress
    rw [target65458]
    exact ⟨move65458, price22616⟩

end Levine.RankThreeLowCharts.Chart373
