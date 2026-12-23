import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65587 : moveTest 65587 = true := by kernel_check_true
private theorem target65587 : target (flat 65587) = 22612 := of_decide_eq_true (by kernel_check_true)

private theorem move65588 : moveTest 65588 = true := by kernel_check_true
private theorem target65588 : target (flat 65588) = 22605 := of_decide_eq_true (by kernel_check_true)

private theorem move65589 : moveTest 65589 = true := by kernel_check_true
private theorem target65589 : target (flat 65589) = 22615 := of_decide_eq_true (by kernel_check_true)

private theorem move65590 : moveTest 65590 = true := by kernel_check_true
private theorem target65590 : target (flat 65590) = 22603 := of_decide_eq_true (by kernel_check_true)

private theorem move65591 : moveTest 65591 = true := by kernel_check_true
private theorem target65591 : target (flat 65591) = 22625 := of_decide_eq_true (by kernel_check_true)

private theorem move65592 : moveTest 65592 = true := by kernel_check_true
private theorem target65592 : target (flat 65592) = 22647 := of_decide_eq_true (by kernel_check_true)

private theorem move65593 : moveTest 65593 = true := by kernel_check_true
private theorem target65593 : target (flat 65593) = 22637 := of_decide_eq_true (by kernel_check_true)

private theorem move65594 : moveTest 65594 = true := by kernel_check_true
private theorem target65594 : target (flat 65594) = 22601 := of_decide_eq_true (by kernel_check_true)

private theorem move65595 : moveTest 65595 = true := by kernel_check_true
private theorem target65595 : target (flat 65595) = 22617 := of_decide_eq_true (by kernel_check_true)

private theorem move65596 : moveTest 65596 = true := by kernel_check_true
private theorem target65596 : target (flat 65596) = 22619 := of_decide_eq_true (by kernel_check_true)

private theorem move65597 : moveTest 65597 = true := by kernel_check_true
private theorem target65597 : target (flat 65597) = 22597 := of_decide_eq_true (by kernel_check_true)

private theorem move65598 : moveTest 65598 = true := by kernel_check_true
private theorem target65598 : target (flat 65598) = 22607 := of_decide_eq_true (by kernel_check_true)

private theorem move65599 : moveTest 65599 = true := by kernel_check_true
private theorem target65599 : target (flat 65599) = 22624 := of_decide_eq_true (by kernel_check_true)

private theorem move65600 : moveTest 65600 = true := by kernel_check_true
private theorem target65600 : target (flat 65600) = 22599 := of_decide_eq_true (by kernel_check_true)

private theorem move65601 : moveTest 65601 = true := by kernel_check_true
private theorem target65601 : target (flat 65601) = 22641 := of_decide_eq_true (by kernel_check_true)

private theorem move65602 : moveTest 65602 = true := by kernel_check_true
private theorem target65602 : target (flat 65602) = 22629 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 65587 ≤ a) (hi : a < 65603) :
    CheckedAddress a := by
  have choice : a = 65587 ∨ a = 65588 ∨ a = 65589 ∨ a = 65590 ∨ a = 65591 ∨ a = 65592 ∨ a = 65593 ∨ a = 65594 ∨ a = 65595 ∨ a = 65596 ∨ a = 65597 ∨ a = 65598 ∨ a = 65599 ∨ a = 65600 ∨ a = 65601 ∨ a = 65602 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65587]
    exact ⟨move65587, price22612⟩
  · unfold CheckedAddress
    rw [target65588]
    exact ⟨move65588, price22605⟩
  · unfold CheckedAddress
    rw [target65589]
    exact ⟨move65589, price22615⟩
  · unfold CheckedAddress
    rw [target65590]
    exact ⟨move65590, price22603⟩
  · unfold CheckedAddress
    rw [target65591]
    exact ⟨move65591, price22625⟩
  · unfold CheckedAddress
    rw [target65592]
    exact ⟨move65592, price22647⟩
  · unfold CheckedAddress
    rw [target65593]
    exact ⟨move65593, price22637⟩
  · unfold CheckedAddress
    rw [target65594]
    exact ⟨move65594, price22601⟩
  · unfold CheckedAddress
    rw [target65595]
    exact ⟨move65595, price22617⟩
  · unfold CheckedAddress
    rw [target65596]
    exact ⟨move65596, price22619⟩
  · unfold CheckedAddress
    rw [target65597]
    exact ⟨move65597, price22597⟩
  · unfold CheckedAddress
    rw [target65598]
    exact ⟨move65598, price22607⟩
  · unfold CheckedAddress
    rw [target65599]
    exact ⟨move65599, price22624⟩
  · unfold CheckedAddress
    rw [target65600]
    exact ⟨move65600, price22599⟩
  · unfold CheckedAddress
    rw [target65601]
    exact ⟨move65601, price22641⟩
  · unfold CheckedAddress
    rw [target65602]
    exact ⟨move65602, price22629⟩

end Levine.RankThreeLowCharts.Chart373
