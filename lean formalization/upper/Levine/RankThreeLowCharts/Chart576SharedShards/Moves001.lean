import Levine.RankThreeLowCharts.Chart576SharedShards.Input
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart576SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move85619 : moveTest 85619 = true := by kernel_check_true
private theorem target85619 : target (flat 85619) = 34515 := of_decide_eq_true (by kernel_check_true)

private theorem move85620 : moveTest 85620 = true := by kernel_check_true
private theorem target85620 : target (flat 85620) = 34475 := of_decide_eq_true (by kernel_check_true)

private theorem move85621 : moveTest 85621 = true := by kernel_check_true
private theorem target85621 : target (flat 85621) = 34506 := of_decide_eq_true (by kernel_check_true)

private theorem move85622 : moveTest 85622 = true := by kernel_check_true
private theorem target85622 : target (flat 85622) = 34551 := of_decide_eq_true (by kernel_check_true)

private theorem move85623 : moveTest 85623 = true := by kernel_check_true
private theorem target85623 : target (flat 85623) = 34534 := of_decide_eq_true (by kernel_check_true)

private theorem move85624 : moveTest 85624 = true := by kernel_check_true
private theorem target85624 : target (flat 85624) = 34539 := of_decide_eq_true (by kernel_check_true)

private theorem move85625 : moveTest 85625 = true := by kernel_check_true
private theorem target85625 : target (flat 85625) = 34512 := of_decide_eq_true (by kernel_check_true)

private theorem move85626 : moveTest 85626 = true := by kernel_check_true
private theorem target85626 : target (flat 85626) = 34514 := of_decide_eq_true (by kernel_check_true)

private theorem move85627 : moveTest 85627 = true := by kernel_check_true
private theorem target85627 : target (flat 85627) = 34474 := of_decide_eq_true (by kernel_check_true)

private theorem move85628 : moveTest 85628 = true := by kernel_check_true
private theorem target85628 : target (flat 85628) = 34505 := of_decide_eq_true (by kernel_check_true)

private theorem move85629 : moveTest 85629 = true := by kernel_check_true
private theorem target85629 : target (flat 85629) = 34533 := of_decide_eq_true (by kernel_check_true)

private theorem move85630 : moveTest 85630 = true := by kernel_check_true
private theorem target85630 : target (flat 85630) = 34538 := of_decide_eq_true (by kernel_check_true)

private theorem move85631 : moveTest 85631 = true := by kernel_check_true
private theorem target85631 : target (flat 85631) = 34531 := of_decide_eq_true (by kernel_check_true)

private theorem move85632 : moveTest 85632 = true := by kernel_check_true
private theorem target85632 : target (flat 85632) = 34558 := of_decide_eq_true (by kernel_check_true)

private theorem move85633 : moveTest 85633 = true := by kernel_check_true
private theorem target85633 : target (flat 85633) = 34548 := of_decide_eq_true (by kernel_check_true)

private theorem move85634 : moveTest 85634 = true := by kernel_check_true
private theorem target85634 : target (flat 85634) = 34547 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 85619 ≤ a) (hi : a < 85635) :
    CheckedAddress a := by
  have choice : a = 85619 ∨ a = 85620 ∨ a = 85621 ∨ a = 85622 ∨ a = 85623 ∨ a = 85624 ∨ a = 85625 ∨ a = 85626 ∨ a = 85627 ∨ a = 85628 ∨ a = 85629 ∨ a = 85630 ∨ a = 85631 ∨ a = 85632 ∨ a = 85633 ∨ a = 85634 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target85619]
    exact ⟨move85619, price34515⟩
  · unfold CheckedAddress
    rw [target85620]
    exact ⟨move85620, price34475⟩
  · unfold CheckedAddress
    rw [target85621]
    exact ⟨move85621, price34506⟩
  · unfold CheckedAddress
    rw [target85622]
    exact ⟨move85622, price34551⟩
  · unfold CheckedAddress
    rw [target85623]
    exact ⟨move85623, price34534⟩
  · unfold CheckedAddress
    rw [target85624]
    exact ⟨move85624, price34539⟩
  · unfold CheckedAddress
    rw [target85625]
    exact ⟨move85625, price34512⟩
  · unfold CheckedAddress
    rw [target85626]
    exact ⟨move85626, price34514⟩
  · unfold CheckedAddress
    rw [target85627]
    exact ⟨move85627, price34474⟩
  · unfold CheckedAddress
    rw [target85628]
    exact ⟨move85628, price34505⟩
  · unfold CheckedAddress
    rw [target85629]
    exact ⟨move85629, price34533⟩
  · unfold CheckedAddress
    rw [target85630]
    exact ⟨move85630, price34538⟩
  · unfold CheckedAddress
    rw [target85631]
    exact ⟨move85631, price34531⟩
  · unfold CheckedAddress
    rw [target85632]
    exact ⟨move85632, price34558⟩
  · unfold CheckedAddress
    rw [target85633]
    exact ⟨move85633, price34548⟩
  · unfold CheckedAddress
    rw [target85634]
    exact ⟨move85634, price34547⟩

end Levine.RankThreeLowCharts.Chart576
