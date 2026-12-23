import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48520 : moveTest 48520 = true := by kernel_check_true
private theorem target48520 : target (flat 48520) = 16950 := of_decide_eq_true (by kernel_check_true)

private theorem move48521 : moveTest 48521 = true := by kernel_check_true
private theorem target48521 : target (flat 48521) = 16987 := of_decide_eq_true (by kernel_check_true)

private theorem move48522 : moveTest 48522 = true := by kernel_check_true
private theorem target48522 : target (flat 48522) = 16957 := of_decide_eq_true (by kernel_check_true)

private theorem move48523 : moveTest 48523 = true := by kernel_check_true
private theorem target48523 : target (flat 48523) = 16996 := of_decide_eq_true (by kernel_check_true)

private theorem move48524 : moveTest 48524 = true := by kernel_check_true
private theorem target48524 : target (flat 48524) = 16980 := of_decide_eq_true (by kernel_check_true)

private theorem move48525 : moveTest 48525 = true := by kernel_check_true
private theorem target48525 : target (flat 48525) = 17012 := of_decide_eq_true (by kernel_check_true)

private theorem move48526 : moveTest 48526 = true := by kernel_check_true
private theorem target48526 : target (flat 48526) = 17001 := of_decide_eq_true (by kernel_check_true)

private theorem move48527 : moveTest 48527 = true := by kernel_check_true
private theorem target48527 : target (flat 48527) = 17005 := of_decide_eq_true (by kernel_check_true)

private theorem move48528 : moveTest 48528 = true := by kernel_check_true
private theorem target48528 : target (flat 48528) = 17001 := of_decide_eq_true (by kernel_check_true)

private theorem move48529 : moveTest 48529 = true := by kernel_check_true
private theorem target48529 : target (flat 48529) = 17012 := of_decide_eq_true (by kernel_check_true)

private theorem move48530 : moveTest 48530 = true := by kernel_check_true
private theorem target48530 : target (flat 48530) = 17005 := of_decide_eq_true (by kernel_check_true)

private theorem move48531 : moveTest 48531 = true := by kernel_check_true
private theorem target48531 : target (flat 48531) = 16991 := of_decide_eq_true (by kernel_check_true)

private theorem move48532 : moveTest 48532 = true := by kernel_check_true
private theorem target48532 : target (flat 48532) = 16952 := of_decide_eq_true (by kernel_check_true)

private theorem move48533 : moveTest 48533 = true := by kernel_check_true
private theorem target48533 : target (flat 48533) = 16989 := of_decide_eq_true (by kernel_check_true)

private theorem move48534 : moveTest 48534 = true := by kernel_check_true
private theorem target48534 : target (flat 48534) = 16968 := of_decide_eq_true (by kernel_check_true)

private theorem move48535 : moveTest 48535 = true := by kernel_check_true
private theorem target48535 : target (flat 48535) = 17006 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 48520 ≤ a) (hi : a < 48536) :
    CheckedAddress a := by
  have choice : a = 48520 ∨ a = 48521 ∨ a = 48522 ∨ a = 48523 ∨ a = 48524 ∨ a = 48525 ∨ a = 48526 ∨ a = 48527 ∨ a = 48528 ∨ a = 48529 ∨ a = 48530 ∨ a = 48531 ∨ a = 48532 ∨ a = 48533 ∨ a = 48534 ∨ a = 48535 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48520]
    exact ⟨move48520, price16950⟩
  · unfold CheckedAddress
    rw [target48521]
    exact ⟨move48521, price16987⟩
  · unfold CheckedAddress
    rw [target48522]
    exact ⟨move48522, price16957⟩
  · unfold CheckedAddress
    rw [target48523]
    exact ⟨move48523, price16996⟩
  · unfold CheckedAddress
    rw [target48524]
    exact ⟨move48524, price16980⟩
  · unfold CheckedAddress
    rw [target48525]
    exact ⟨move48525, price17012⟩
  · unfold CheckedAddress
    rw [target48526]
    exact ⟨move48526, price17001⟩
  · unfold CheckedAddress
    rw [target48527]
    exact ⟨move48527, price17005⟩
  · unfold CheckedAddress
    rw [target48528]
    exact ⟨move48528, price17001⟩
  · unfold CheckedAddress
    rw [target48529]
    exact ⟨move48529, price17012⟩
  · unfold CheckedAddress
    rw [target48530]
    exact ⟨move48530, price17005⟩
  · unfold CheckedAddress
    rw [target48531]
    exact ⟨move48531, price16991⟩
  · unfold CheckedAddress
    rw [target48532]
    exact ⟨move48532, price16952⟩
  · unfold CheckedAddress
    rw [target48533]
    exact ⟨move48533, price16989⟩
  · unfold CheckedAddress
    rw [target48534]
    exact ⟨move48534, price16968⟩
  · unfold CheckedAddress
    rw [target48535]
    exact ⟨move48535, price17006⟩

end Levine.RankThreeLowCharts.Chart239
