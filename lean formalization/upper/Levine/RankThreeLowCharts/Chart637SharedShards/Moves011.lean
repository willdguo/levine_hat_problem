import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88813 : moveTest 88813 = true := by kernel_check_true
private theorem target88813 : target (flat 88813) = 36168 := of_decide_eq_true (by kernel_check_true)

private theorem move88814 : moveTest 88814 = true := by kernel_check_true
private theorem target88814 : target (flat 88814) = 36207 := of_decide_eq_true (by kernel_check_true)

private theorem move88815 : moveTest 88815 = true := by kernel_check_true
private theorem target88815 : target (flat 88815) = 36120 := of_decide_eq_true (by kernel_check_true)

private theorem move88816 : moveTest 88816 = true := by kernel_check_true
private theorem target88816 : target (flat 88816) = 36132 := of_decide_eq_true (by kernel_check_true)

private theorem move88817 : moveTest 88817 = true := by kernel_check_true
private theorem target88817 : target (flat 88817) = 36157 := of_decide_eq_true (by kernel_check_true)

private theorem move88818 : moveTest 88818 = true := by kernel_check_true
private theorem target88818 : target (flat 88818) = 36162 := of_decide_eq_true (by kernel_check_true)

private theorem move88819 : moveTest 88819 = true := by kernel_check_true
private theorem target88819 : target (flat 88819) = 36215 := of_decide_eq_true (by kernel_check_true)

private theorem move88820 : moveTest 88820 = true := by kernel_check_true
private theorem target88820 : target (flat 88820) = 36180 := of_decide_eq_true (by kernel_check_true)

private theorem move88821 : moveTest 88821 = true := by kernel_check_true
private theorem target88821 : target (flat 88821) = 36214 := of_decide_eq_true (by kernel_check_true)

private theorem move88822 : moveTest 88822 = true := by kernel_check_true
private theorem target88822 : target (flat 88822) = 36124 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 88813 ≤ a) (hi : a < 88823) :
    CheckedAddress a := by
  have choice : a = 88813 ∨ a = 88814 ∨ a = 88815 ∨ a = 88816 ∨ a = 88817 ∨ a = 88818 ∨ a = 88819 ∨ a = 88820 ∨ a = 88821 ∨ a = 88822 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88813]
    exact ⟨move88813, price36168⟩
  · unfold CheckedAddress
    rw [target88814]
    exact ⟨move88814, price36207⟩
  · unfold CheckedAddress
    rw [target88815]
    exact ⟨move88815, price36120⟩
  · unfold CheckedAddress
    rw [target88816]
    exact ⟨move88816, price36132⟩
  · unfold CheckedAddress
    rw [target88817]
    exact ⟨move88817, price36157⟩
  · unfold CheckedAddress
    rw [target88818]
    exact ⟨move88818, price36162⟩
  · unfold CheckedAddress
    rw [target88819]
    exact ⟨move88819, price36215⟩
  · unfold CheckedAddress
    rw [target88820]
    exact ⟨move88820, price36180⟩
  · unfold CheckedAddress
    rw [target88821]
    exact ⟨move88821, price36214⟩
  · unfold CheckedAddress
    rw [target88822]
    exact ⟨move88822, price36124⟩

end Levine.RankThreeLowCharts.Chart637
