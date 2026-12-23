import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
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
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65475 : moveTest 65475 = true := by kernel_check_true
private theorem target65475 : target (flat 65475) = 22620 := of_decide_eq_true (by kernel_check_true)

private theorem move65476 : moveTest 65476 = true := by kernel_check_true
private theorem target65476 : target (flat 65476) = 22630 := of_decide_eq_true (by kernel_check_true)

private theorem move65477 : moveTest 65477 = true := by kernel_check_true
private theorem target65477 : target (flat 65477) = 22634 := of_decide_eq_true (by kernel_check_true)

private theorem move65478 : moveTest 65478 = true := by kernel_check_true
private theorem target65478 : target (flat 65478) = 22588 := of_decide_eq_true (by kernel_check_true)

private theorem move65479 : moveTest 65479 = true := by kernel_check_true
private theorem target65479 : target (flat 65479) = 22592 := of_decide_eq_true (by kernel_check_true)

private theorem move65480 : moveTest 65480 = true := by kernel_check_true
private theorem target65480 : target (flat 65480) = 22644 := of_decide_eq_true (by kernel_check_true)

private theorem move65481 : moveTest 65481 = true := by kernel_check_true
private theorem target65481 : target (flat 65481) = 22632 := of_decide_eq_true (by kernel_check_true)

private theorem move65482 : moveTest 65482 = true := by kernel_check_true
private theorem target65482 : target (flat 65482) = 22627 := of_decide_eq_true (by kernel_check_true)

private theorem move65483 : moveTest 65483 = true := by kernel_check_true
private theorem target65483 : target (flat 65483) = 22654 := of_decide_eq_true (by kernel_check_true)

private theorem move65484 : moveTest 65484 = true := by kernel_check_true
private theorem target65484 : target (flat 65484) = 22594 := of_decide_eq_true (by kernel_check_true)

private theorem move65485 : moveTest 65485 = true := by kernel_check_true
private theorem target65485 : target (flat 65485) = 22611 := of_decide_eq_true (by kernel_check_true)

private theorem move65486 : moveTest 65486 = true := by kernel_check_true
private theorem target65486 : target (flat 65486) = 22590 := of_decide_eq_true (by kernel_check_true)

private theorem move65487 : moveTest 65487 = true := by kernel_check_true
private theorem target65487 : target (flat 65487) = 22610 := of_decide_eq_true (by kernel_check_true)

private theorem move65488 : moveTest 65488 = true := by kernel_check_true
private theorem target65488 : target (flat 65488) = 22604 := of_decide_eq_true (by kernel_check_true)

private theorem move65489 : moveTest 65489 = true := by kernel_check_true
private theorem target65489 : target (flat 65489) = 22651 := of_decide_eq_true (by kernel_check_true)

private theorem move65490 : moveTest 65490 = true := by kernel_check_true
private theorem target65490 : target (flat 65490) = 22639 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 65475 ≤ a) (hi : a < 65491) :
    CheckedAddress a := by
  have choice : a = 65475 ∨ a = 65476 ∨ a = 65477 ∨ a = 65478 ∨ a = 65479 ∨ a = 65480 ∨ a = 65481 ∨ a = 65482 ∨ a = 65483 ∨ a = 65484 ∨ a = 65485 ∨ a = 65486 ∨ a = 65487 ∨ a = 65488 ∨ a = 65489 ∨ a = 65490 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65475]
    exact ⟨move65475, price22620⟩
  · unfold CheckedAddress
    rw [target65476]
    exact ⟨move65476, price22630⟩
  · unfold CheckedAddress
    rw [target65477]
    exact ⟨move65477, price22634⟩
  · unfold CheckedAddress
    rw [target65478]
    exact ⟨move65478, price22588⟩
  · unfold CheckedAddress
    rw [target65479]
    exact ⟨move65479, price22592⟩
  · unfold CheckedAddress
    rw [target65480]
    exact ⟨move65480, price22644⟩
  · unfold CheckedAddress
    rw [target65481]
    exact ⟨move65481, price22632⟩
  · unfold CheckedAddress
    rw [target65482]
    exact ⟨move65482, price22627⟩
  · unfold CheckedAddress
    rw [target65483]
    exact ⟨move65483, price22654⟩
  · unfold CheckedAddress
    rw [target65484]
    exact ⟨move65484, price22594⟩
  · unfold CheckedAddress
    rw [target65485]
    exact ⟨move65485, price22611⟩
  · unfold CheckedAddress
    rw [target65486]
    exact ⟨move65486, price22590⟩
  · unfold CheckedAddress
    rw [target65487]
    exact ⟨move65487, price22610⟩
  · unfold CheckedAddress
    rw [target65488]
    exact ⟨move65488, price22604⟩
  · unfold CheckedAddress
    rw [target65489]
    exact ⟨move65489, price22651⟩
  · unfold CheckedAddress
    rw [target65490]
    exact ⟨move65490, price22639⟩

end Levine.RankThreeLowCharts.Chart373
