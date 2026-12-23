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

private theorem move65619 : moveTest 65619 = true := by kernel_check_true
private theorem target65619 : target (flat 65619) = 22601 := of_decide_eq_true (by kernel_check_true)

private theorem move65620 : moveTest 65620 = true := by kernel_check_true
private theorem target65620 : target (flat 65620) = 22619 := of_decide_eq_true (by kernel_check_true)

private theorem move65621 : moveTest 65621 = true := by kernel_check_true
private theorem target65621 : target (flat 65621) = 22617 := of_decide_eq_true (by kernel_check_true)

private theorem move65622 : moveTest 65622 = true := by kernel_check_true
private theorem target65622 : target (flat 65622) = 22599 := of_decide_eq_true (by kernel_check_true)

private theorem move65623 : moveTest 65623 = true := by kernel_check_true
private theorem target65623 : target (flat 65623) = 22609 := of_decide_eq_true (by kernel_check_true)

private theorem move65624 : moveTest 65624 = true := by kernel_check_true
private theorem target65624 : target (flat 65624) = 22621 := of_decide_eq_true (by kernel_check_true)

private theorem move65625 : moveTest 65625 = true := by kernel_check_true
private theorem target65625 : target (flat 65625) = 22597 := of_decide_eq_true (by kernel_check_true)

private theorem move65626 : moveTest 65626 = true := by kernel_check_true
private theorem target65626 : target (flat 65626) = 22643 := of_decide_eq_true (by kernel_check_true)

private theorem move65627 : moveTest 65627 = true := by kernel_check_true
private theorem target65627 : target (flat 65627) = 22631 := of_decide_eq_true (by kernel_check_true)

private theorem move65628 : moveTest 65628 = true := by kernel_check_true
private theorem target65628 : target (flat 65628) = 22607 := of_decide_eq_true (by kernel_check_true)

private theorem move65629 : moveTest 65629 = true := by kernel_check_true
private theorem target65629 : target (flat 65629) = 22641 := of_decide_eq_true (by kernel_check_true)

private theorem move65630 : moveTest 65630 = true := by kernel_check_true
private theorem target65630 : target (flat 65630) = 22649 := of_decide_eq_true (by kernel_check_true)

private theorem move65631 : moveTest 65631 = true := by kernel_check_true
private theorem target65631 : target (flat 65631) = 22624 := of_decide_eq_true (by kernel_check_true)

private theorem move65632 : moveTest 65632 = true := by kernel_check_true
private theorem target65632 : target (flat 65632) = 22629 := of_decide_eq_true (by kernel_check_true)

private theorem move65633 : moveTest 65633 = true := by kernel_check_true
private theorem target65633 : target (flat 65633) = 22635 := of_decide_eq_true (by kernel_check_true)

private theorem move65634 : moveTest 65634 = true := by kernel_check_true
private theorem target65634 : target (flat 65634) = 22615 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 65619 ≤ a) (hi : a < 65635) :
    CheckedAddress a := by
  have choice : a = 65619 ∨ a = 65620 ∨ a = 65621 ∨ a = 65622 ∨ a = 65623 ∨ a = 65624 ∨ a = 65625 ∨ a = 65626 ∨ a = 65627 ∨ a = 65628 ∨ a = 65629 ∨ a = 65630 ∨ a = 65631 ∨ a = 65632 ∨ a = 65633 ∨ a = 65634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65619]
    exact ⟨move65619, price22601⟩
  · unfold CheckedAddress
    rw [target65620]
    exact ⟨move65620, price22619⟩
  · unfold CheckedAddress
    rw [target65621]
    exact ⟨move65621, price22617⟩
  · unfold CheckedAddress
    rw [target65622]
    exact ⟨move65622, price22599⟩
  · unfold CheckedAddress
    rw [target65623]
    exact ⟨move65623, price22609⟩
  · unfold CheckedAddress
    rw [target65624]
    exact ⟨move65624, price22621⟩
  · unfold CheckedAddress
    rw [target65625]
    exact ⟨move65625, price22597⟩
  · unfold CheckedAddress
    rw [target65626]
    exact ⟨move65626, price22643⟩
  · unfold CheckedAddress
    rw [target65627]
    exact ⟨move65627, price22631⟩
  · unfold CheckedAddress
    rw [target65628]
    exact ⟨move65628, price22607⟩
  · unfold CheckedAddress
    rw [target65629]
    exact ⟨move65629, price22641⟩
  · unfold CheckedAddress
    rw [target65630]
    exact ⟨move65630, price22649⟩
  · unfold CheckedAddress
    rw [target65631]
    exact ⟨move65631, price22624⟩
  · unfold CheckedAddress
    rw [target65632]
    exact ⟨move65632, price22629⟩
  · unfold CheckedAddress
    rw [target65633]
    exact ⟨move65633, price22635⟩
  · unfold CheckedAddress
    rw [target65634]
    exact ⟨move65634, price22615⟩

end Levine.RankThreeLowCharts.Chart373
