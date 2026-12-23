import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88637 : moveTest 88637 = true := by kernel_check_true
private theorem target88637 : target (flat 88637) = 36137 := of_decide_eq_true (by kernel_check_true)

private theorem move88638 : moveTest 88638 = true := by kernel_check_true
private theorem target88638 : target (flat 88638) = 36166 := of_decide_eq_true (by kernel_check_true)

private theorem move88639 : moveTest 88639 = true := by kernel_check_true
private theorem target88639 : target (flat 88639) = 36165 := of_decide_eq_true (by kernel_check_true)

private theorem move88640 : moveTest 88640 = true := by kernel_check_true
private theorem target88640 : target (flat 88640) = 36136 := of_decide_eq_true (by kernel_check_true)

private theorem move88641 : moveTest 88641 = true := by kernel_check_true
private theorem target88641 : target (flat 88641) = 36175 := of_decide_eq_true (by kernel_check_true)

private theorem move88642 : moveTest 88642 = true := by kernel_check_true
private theorem target88642 : target (flat 88642) = 36164 := of_decide_eq_true (by kernel_check_true)

private theorem move88643 : moveTest 88643 = true := by kernel_check_true
private theorem target88643 : target (flat 88643) = 36174 := of_decide_eq_true (by kernel_check_true)

private theorem move88644 : moveTest 88644 = true := by kernel_check_true
private theorem target88644 : target (flat 88644) = 36138 := of_decide_eq_true (by kernel_check_true)

private theorem move88645 : moveTest 88645 = true := by kernel_check_true
private theorem target88645 : target (flat 88645) = 36172 := of_decide_eq_true (by kernel_check_true)

private theorem move88646 : moveTest 88646 = true := by kernel_check_true
private theorem target88646 : target (flat 88646) = 36171 := of_decide_eq_true (by kernel_check_true)

private theorem move88647 : moveTest 88647 = true := by kernel_check_true
private theorem target88647 : target (flat 88647) = 36167 := of_decide_eq_true (by kernel_check_true)

private theorem move88648 : moveTest 88648 = true := by kernel_check_true
private theorem target88648 : target (flat 88648) = 36135 := of_decide_eq_true (by kernel_check_true)

private theorem move88649 : moveTest 88649 = true := by kernel_check_true
private theorem target88649 : target (flat 88649) = 36139 := of_decide_eq_true (by kernel_check_true)

private theorem move88650 : moveTest 88650 = true := by kernel_check_true
private theorem target88650 : target (flat 88650) = 36118 := of_decide_eq_true (by kernel_check_true)

private theorem move88651 : moveTest 88651 = true := by kernel_check_true
private theorem target88651 : target (flat 88651) = 36134 := of_decide_eq_true (by kernel_check_true)

private theorem move88652 : moveTest 88652 = true := by kernel_check_true
private theorem target88652 : target (flat 88652) = 36146 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 88637 ≤ a) (hi : a < 88653) :
    CheckedAddress a := by
  have choice : a = 88637 ∨ a = 88638 ∨ a = 88639 ∨ a = 88640 ∨ a = 88641 ∨ a = 88642 ∨ a = 88643 ∨ a = 88644 ∨ a = 88645 ∨ a = 88646 ∨ a = 88647 ∨ a = 88648 ∨ a = 88649 ∨ a = 88650 ∨ a = 88651 ∨ a = 88652 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88637]
    exact ⟨move88637, price36137⟩
  · unfold CheckedAddress
    rw [target88638]
    exact ⟨move88638, price36166⟩
  · unfold CheckedAddress
    rw [target88639]
    exact ⟨move88639, price36165⟩
  · unfold CheckedAddress
    rw [target88640]
    exact ⟨move88640, price36136⟩
  · unfold CheckedAddress
    rw [target88641]
    exact ⟨move88641, price36175⟩
  · unfold CheckedAddress
    rw [target88642]
    exact ⟨move88642, price36164⟩
  · unfold CheckedAddress
    rw [target88643]
    exact ⟨move88643, price36174⟩
  · unfold CheckedAddress
    rw [target88644]
    exact ⟨move88644, price36138⟩
  · unfold CheckedAddress
    rw [target88645]
    exact ⟨move88645, price36172⟩
  · unfold CheckedAddress
    rw [target88646]
    exact ⟨move88646, price36171⟩
  · unfold CheckedAddress
    rw [target88647]
    exact ⟨move88647, price36167⟩
  · unfold CheckedAddress
    rw [target88648]
    exact ⟨move88648, price36135⟩
  · unfold CheckedAddress
    rw [target88649]
    exact ⟨move88649, price36139⟩
  · unfold CheckedAddress
    rw [target88650]
    exact ⟨move88650, price36118⟩
  · unfold CheckedAddress
    rw [target88651]
    exact ⟨move88651, price36134⟩
  · unfold CheckedAddress
    rw [target88652]
    exact ⟨move88652, price36146⟩

end Levine.RankThreeLowCharts.Chart637
