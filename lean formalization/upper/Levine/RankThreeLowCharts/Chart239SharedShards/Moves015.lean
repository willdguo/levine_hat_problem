import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48632 : moveTest 48632 = true := by kernel_check_true
private theorem target48632 : target (flat 48632) = 17009 := of_decide_eq_true (by kernel_check_true)

private theorem move48633 : moveTest 48633 = true := by kernel_check_true
private theorem target48633 : target (flat 48633) = 16942 := of_decide_eq_true (by kernel_check_true)

private theorem move48634 : moveTest 48634 = true := by kernel_check_true
private theorem target48634 : target (flat 48634) = 16936 := of_decide_eq_true (by kernel_check_true)

private theorem move48635 : moveTest 48635 = true := by kernel_check_true
private theorem target48635 : target (flat 48635) = 16931 := of_decide_eq_true (by kernel_check_true)

private theorem move48636 : moveTest 48636 = true := by kernel_check_true
private theorem target48636 : target (flat 48636) = 16943 := of_decide_eq_true (by kernel_check_true)

private theorem move48637 : moveTest 48637 = true := by kernel_check_true
private theorem target48637 : target (flat 48637) = 16987 := of_decide_eq_true (by kernel_check_true)

private theorem move48638 : moveTest 48638 = true := by kernel_check_true
private theorem target48638 : target (flat 48638) = 16950 := of_decide_eq_true (by kernel_check_true)

private theorem move48639 : moveTest 48639 = true := by kernel_check_true
private theorem target48639 : target (flat 48639) = 16990 := of_decide_eq_true (by kernel_check_true)

private theorem move48640 : moveTest 48640 = true := by kernel_check_true
private theorem target48640 : target (flat 48640) = 16977 := of_decide_eq_true (by kernel_check_true)

private theorem move48641 : moveTest 48641 = true := by kernel_check_true
private theorem target48641 : target (flat 48641) = 16956 := of_decide_eq_true (by kernel_check_true)

private theorem move48642 : moveTest 48642 = true := by kernel_check_true
private theorem target48642 : target (flat 48642) = 16997 := of_decide_eq_true (by kernel_check_true)

private theorem move48643 : moveTest 48643 = true := by kernel_check_true
private theorem target48643 : target (flat 48643) = 16996 := of_decide_eq_true (by kernel_check_true)

private theorem move48644 : moveTest 48644 = true := by kernel_check_true
private theorem target48644 : target (flat 48644) = 16980 := of_decide_eq_true (by kernel_check_true)

private theorem move48645 : moveTest 48645 = true := by kernel_check_true
private theorem target48645 : target (flat 48645) = 16957 := of_decide_eq_true (by kernel_check_true)

private theorem move48646 : moveTest 48646 = true := by kernel_check_true
private theorem target48646 : target (flat 48646) = 16996 := of_decide_eq_true (by kernel_check_true)

private theorem move48647 : moveTest 48647 = true := by kernel_check_true
private theorem target48647 : target (flat 48647) = 16980 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 48632 ≤ a) (hi : a < 48648) :
    CheckedAddress a := by
  have choice : a = 48632 ∨ a = 48633 ∨ a = 48634 ∨ a = 48635 ∨ a = 48636 ∨ a = 48637 ∨ a = 48638 ∨ a = 48639 ∨ a = 48640 ∨ a = 48641 ∨ a = 48642 ∨ a = 48643 ∨ a = 48644 ∨ a = 48645 ∨ a = 48646 ∨ a = 48647 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48632]
    exact ⟨move48632, price17009⟩
  · unfold CheckedAddress
    rw [target48633]
    exact ⟨move48633, price16942⟩
  · unfold CheckedAddress
    rw [target48634]
    exact ⟨move48634, price16936⟩
  · unfold CheckedAddress
    rw [target48635]
    exact ⟨move48635, price16931⟩
  · unfold CheckedAddress
    rw [target48636]
    exact ⟨move48636, price16943⟩
  · unfold CheckedAddress
    rw [target48637]
    exact ⟨move48637, price16987⟩
  · unfold CheckedAddress
    rw [target48638]
    exact ⟨move48638, price16950⟩
  · unfold CheckedAddress
    rw [target48639]
    exact ⟨move48639, price16990⟩
  · unfold CheckedAddress
    rw [target48640]
    exact ⟨move48640, price16977⟩
  · unfold CheckedAddress
    rw [target48641]
    exact ⟨move48641, price16956⟩
  · unfold CheckedAddress
    rw [target48642]
    exact ⟨move48642, price16997⟩
  · unfold CheckedAddress
    rw [target48643]
    exact ⟨move48643, price16996⟩
  · unfold CheckedAddress
    rw [target48644]
    exact ⟨move48644, price16980⟩
  · unfold CheckedAddress
    rw [target48645]
    exact ⟨move48645, price16957⟩
  · unfold CheckedAddress
    rw [target48646]
    exact ⟨move48646, price16996⟩
  · unfold CheckedAddress
    rw [target48647]
    exact ⟨move48647, price16980⟩

end Levine.RankThreeLowCharts.Chart239
