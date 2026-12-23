import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85699 : moveTest 85699 = true := by kernel_check_true
private theorem target85699 : target (flat 85699) = 34481 := of_decide_eq_true (by kernel_check_true)

private theorem move85700 : moveTest 85700 = true := by kernel_check_true
private theorem target85700 : target (flat 85700) = 34480 := of_decide_eq_true (by kernel_check_true)

private theorem move85701 : moveTest 85701 = true := by kernel_check_true
private theorem target85701 : target (flat 85701) = 34467 := of_decide_eq_true (by kernel_check_true)

private theorem move85702 : moveTest 85702 = true := by kernel_check_true
private theorem target85702 : target (flat 85702) = 34484 := of_decide_eq_true (by kernel_check_true)

private theorem move85703 : moveTest 85703 = true := by kernel_check_true
private theorem target85703 : target (flat 85703) = 34490 := of_decide_eq_true (by kernel_check_true)

private theorem move85704 : moveTest 85704 = true := by kernel_check_true
private theorem target85704 : target (flat 85704) = 34496 := of_decide_eq_true (by kernel_check_true)

private theorem move85705 : moveTest 85705 = true := by kernel_check_true
private theorem target85705 : target (flat 85705) = 34470 := of_decide_eq_true (by kernel_check_true)

private theorem move85706 : moveTest 85706 = true := by kernel_check_true
private theorem target85706 : target (flat 85706) = 34486 := of_decide_eq_true (by kernel_check_true)

private theorem move85707 : moveTest 85707 = true := by kernel_check_true
private theorem target85707 : target (flat 85707) = 34519 := of_decide_eq_true (by kernel_check_true)

private theorem move85708 : moveTest 85708 = true := by kernel_check_true
private theorem target85708 : target (flat 85708) = 34521 := of_decide_eq_true (by kernel_check_true)

private theorem move85709 : moveTest 85709 = true := by kernel_check_true
private theorem target85709 : target (flat 85709) = 34498 := of_decide_eq_true (by kernel_check_true)

private theorem move85710 : moveTest 85710 = true := by kernel_check_true
private theorem target85710 : target (flat 85710) = 34525 := of_decide_eq_true (by kernel_check_true)

private theorem move85711 : moveTest 85711 = true := by kernel_check_true
private theorem target85711 : target (flat 85711) = 34472 := of_decide_eq_true (by kernel_check_true)

private theorem move85712 : moveTest 85712 = true := by kernel_check_true
private theorem target85712 : target (flat 85712) = 34488 := of_decide_eq_true (by kernel_check_true)

private theorem move85713 : moveTest 85713 = true := by kernel_check_true
private theorem target85713 : target (flat 85713) = 34527 := of_decide_eq_true (by kernel_check_true)

private theorem move85714 : moveTest 85714 = true := by kernel_check_true
private theorem target85714 : target (flat 85714) = 34549 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 85699 ≤ a) (hi : a < 85715) :
    CheckedAddress a := by
  have choice : a = 85699 ∨ a = 85700 ∨ a = 85701 ∨ a = 85702 ∨ a = 85703 ∨ a = 85704 ∨ a = 85705 ∨ a = 85706 ∨ a = 85707 ∨ a = 85708 ∨ a = 85709 ∨ a = 85710 ∨ a = 85711 ∨ a = 85712 ∨ a = 85713 ∨ a = 85714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85699]
    exact ⟨move85699, price34481⟩
  · unfold CheckedAddress
    rw [target85700]
    exact ⟨move85700, price34480⟩
  · unfold CheckedAddress
    rw [target85701]
    exact ⟨move85701, price34467⟩
  · unfold CheckedAddress
    rw [target85702]
    exact ⟨move85702, price34484⟩
  · unfold CheckedAddress
    rw [target85703]
    exact ⟨move85703, price34490⟩
  · unfold CheckedAddress
    rw [target85704]
    exact ⟨move85704, price34496⟩
  · unfold CheckedAddress
    rw [target85705]
    exact ⟨move85705, price34470⟩
  · unfold CheckedAddress
    rw [target85706]
    exact ⟨move85706, price34486⟩
  · unfold CheckedAddress
    rw [target85707]
    exact ⟨move85707, price34519⟩
  · unfold CheckedAddress
    rw [target85708]
    exact ⟨move85708, price34521⟩
  · unfold CheckedAddress
    rw [target85709]
    exact ⟨move85709, price34498⟩
  · unfold CheckedAddress
    rw [target85710]
    exact ⟨move85710, price34525⟩
  · unfold CheckedAddress
    rw [target85711]
    exact ⟨move85711, price34472⟩
  · unfold CheckedAddress
    rw [target85712]
    exact ⟨move85712, price34488⟩
  · unfold CheckedAddress
    rw [target85713]
    exact ⟨move85713, price34527⟩
  · unfold CheckedAddress
    rw [target85714]
    exact ⟨move85714, price34549⟩

end Levine.RankThreeLowCharts.Chart576
