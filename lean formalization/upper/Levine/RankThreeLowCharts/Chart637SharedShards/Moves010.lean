import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88797 : moveTest 88797 = true := by kernel_check_true
private theorem target88797 : target (flat 88797) = 36198 := of_decide_eq_true (by kernel_check_true)

private theorem move88798 : moveTest 88798 = true := by kernel_check_true
private theorem target88798 : target (flat 88798) = 36207 := of_decide_eq_true (by kernel_check_true)

private theorem move88799 : moveTest 88799 = true := by kernel_check_true
private theorem target88799 : target (flat 88799) = 36162 := of_decide_eq_true (by kernel_check_true)

private theorem move88800 : moveTest 88800 = true := by kernel_check_true
private theorem target88800 : target (flat 88800) = 36208 := of_decide_eq_true (by kernel_check_true)

private theorem move88801 : moveTest 88801 = true := by kernel_check_true
private theorem target88801 : target (flat 88801) = 36120 := of_decide_eq_true (by kernel_check_true)

private theorem move88802 : moveTest 88802 = true := by kernel_check_true
private theorem target88802 : target (flat 88802) = 36133 := of_decide_eq_true (by kernel_check_true)

private theorem move88803 : moveTest 88803 = true := by kernel_check_true
private theorem target88803 : target (flat 88803) = 36158 := of_decide_eq_true (by kernel_check_true)

private theorem move88804 : moveTest 88804 = true := by kernel_check_true
private theorem target88804 : target (flat 88804) = 36201 := of_decide_eq_true (by kernel_check_true)

private theorem move88805 : moveTest 88805 = true := by kernel_check_true
private theorem target88805 : target (flat 88805) = 36168 := of_decide_eq_true (by kernel_check_true)

private theorem move88806 : moveTest 88806 = true := by kernel_check_true
private theorem target88806 : target (flat 88806) = 36214 := of_decide_eq_true (by kernel_check_true)

private theorem move88807 : moveTest 88807 = true := by kernel_check_true
private theorem target88807 : target (flat 88807) = 36180 := of_decide_eq_true (by kernel_check_true)

private theorem move88808 : moveTest 88808 = true := by kernel_check_true
private theorem target88808 : target (flat 88808) = 36215 := of_decide_eq_true (by kernel_check_true)

private theorem move88809 : moveTest 88809 = true := by kernel_check_true
private theorem target88809 : target (flat 88809) = 36125 := of_decide_eq_true (by kernel_check_true)

private theorem move88810 : moveTest 88810 = true := by kernel_check_true
private theorem target88810 : target (flat 88810) = 36133 := of_decide_eq_true (by kernel_check_true)

private theorem move88811 : moveTest 88811 = true := by kernel_check_true
private theorem target88811 : target (flat 88811) = 36202 := of_decide_eq_true (by kernel_check_true)

private theorem move88812 : moveTest 88812 = true := by kernel_check_true
private theorem target88812 : target (flat 88812) = 36208 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 88797 ≤ a) (hi : a < 88813) :
    CheckedAddress a := by
  have choice : a = 88797 ∨ a = 88798 ∨ a = 88799 ∨ a = 88800 ∨ a = 88801 ∨ a = 88802 ∨ a = 88803 ∨ a = 88804 ∨ a = 88805 ∨ a = 88806 ∨ a = 88807 ∨ a = 88808 ∨ a = 88809 ∨ a = 88810 ∨ a = 88811 ∨ a = 88812 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88797]
    exact ⟨move88797, price36198⟩
  · unfold CheckedAddress
    rw [target88798]
    exact ⟨move88798, price36207⟩
  · unfold CheckedAddress
    rw [target88799]
    exact ⟨move88799, price36162⟩
  · unfold CheckedAddress
    rw [target88800]
    exact ⟨move88800, price36208⟩
  · unfold CheckedAddress
    rw [target88801]
    exact ⟨move88801, price36120⟩
  · unfold CheckedAddress
    rw [target88802]
    exact ⟨move88802, price36133⟩
  · unfold CheckedAddress
    rw [target88803]
    exact ⟨move88803, price36158⟩
  · unfold CheckedAddress
    rw [target88804]
    exact ⟨move88804, price36201⟩
  · unfold CheckedAddress
    rw [target88805]
    exact ⟨move88805, price36168⟩
  · unfold CheckedAddress
    rw [target88806]
    exact ⟨move88806, price36214⟩
  · unfold CheckedAddress
    rw [target88807]
    exact ⟨move88807, price36180⟩
  · unfold CheckedAddress
    rw [target88808]
    exact ⟨move88808, price36215⟩
  · unfold CheckedAddress
    rw [target88809]
    exact ⟨move88809, price36125⟩
  · unfold CheckedAddress
    rw [target88810]
    exact ⟨move88810, price36133⟩
  · unfold CheckedAddress
    rw [target88811]
    exact ⟨move88811, price36202⟩
  · unfold CheckedAddress
    rw [target88812]
    exact ⟨move88812, price36208⟩

end Levine.RankThreeLowCharts.Chart637
