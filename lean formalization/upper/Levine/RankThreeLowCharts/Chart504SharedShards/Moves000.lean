import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79680 : moveTest 79680 = true := by kernel_check_true
private theorem target79680 : target (flat 79680) = 30605 := of_decide_eq_true (by kernel_check_true)

private theorem move79681 : moveTest 79681 = true := by kernel_check_true
private theorem target79681 : target (flat 79681) = 30605 := of_decide_eq_true (by kernel_check_true)

private theorem move79682 : moveTest 79682 = true := by kernel_check_true
private theorem target79682 : target (flat 79682) = 30614 := of_decide_eq_true (by kernel_check_true)

private theorem move79683 : moveTest 79683 = true := by kernel_check_true
private theorem target79683 : target (flat 79683) = 30614 := of_decide_eq_true (by kernel_check_true)

private theorem move79684 : moveTest 79684 = true := by kernel_check_true
private theorem target79684 : target (flat 79684) = 30609 := of_decide_eq_true (by kernel_check_true)

private theorem move79685 : moveTest 79685 = true := by kernel_check_true
private theorem target79685 : target (flat 79685) = 30609 := of_decide_eq_true (by kernel_check_true)

private theorem move79686 : moveTest 79686 = true := by kernel_check_true
private theorem target79686 : target (flat 79686) = 30612 := of_decide_eq_true (by kernel_check_true)

private theorem move79687 : moveTest 79687 = true := by kernel_check_true
private theorem target79687 : target (flat 79687) = 30612 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 79680 ≤ a) (hi : a < 79688) :
    CheckedAddress a := by
  have choice : a = 79680 ∨ a = 79681 ∨ a = 79682 ∨ a = 79683 ∨ a = 79684 ∨ a = 79685 ∨ a = 79686 ∨ a = 79687 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79680]
    exact ⟨move79680, price30605⟩
  · unfold CheckedAddress
    rw [target79681]
    exact ⟨move79681, price30605⟩
  · unfold CheckedAddress
    rw [target79682]
    exact ⟨move79682, price30614⟩
  · unfold CheckedAddress
    rw [target79683]
    exact ⟨move79683, price30614⟩
  · unfold CheckedAddress
    rw [target79684]
    exact ⟨move79684, price30609⟩
  · unfold CheckedAddress
    rw [target79685]
    exact ⟨move79685, price30609⟩
  · unfold CheckedAddress
    rw [target79686]
    exact ⟨move79686, price30612⟩
  · unfold CheckedAddress
    rw [target79687]
    exact ⟨move79687, price30612⟩

end Levine.RankThreeLowCharts.Chart504
