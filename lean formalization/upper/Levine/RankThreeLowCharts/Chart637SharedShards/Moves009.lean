import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices012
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

private theorem move88781 : moveTest 88781 = true := by kernel_check_true
private theorem target88781 : target (flat 88781) = 36131 := of_decide_eq_true (by kernel_check_true)

private theorem move88782 : moveTest 88782 = true := by kernel_check_true
private theorem target88782 : target (flat 88782) = 36196 := of_decide_eq_true (by kernel_check_true)

private theorem move88783 : moveTest 88783 = true := by kernel_check_true
private theorem target88783 : target (flat 88783) = 36206 := of_decide_eq_true (by kernel_check_true)

private theorem move88784 : moveTest 88784 = true := by kernel_check_true
private theorem target88784 : target (flat 88784) = 36117 := of_decide_eq_true (by kernel_check_true)

private theorem move88785 : moveTest 88785 = true := by kernel_check_true
private theorem target88785 : target (flat 88785) = 36127 := of_decide_eq_true (by kernel_check_true)

private theorem move88786 : moveTest 88786 = true := by kernel_check_true
private theorem target88786 : target (flat 88786) = 36131 := of_decide_eq_true (by kernel_check_true)

private theorem move88787 : moveTest 88787 = true := by kernel_check_true
private theorem target88787 : target (flat 88787) = 36213 := of_decide_eq_true (by kernel_check_true)

private theorem move88788 : moveTest 88788 = true := by kernel_check_true
private theorem target88788 : target (flat 88788) = 36145 := of_decide_eq_true (by kernel_check_true)

private theorem move88789 : moveTest 88789 = true := by kernel_check_true
private theorem target88789 : target (flat 88789) = 36209 := of_decide_eq_true (by kernel_check_true)

private theorem move88790 : moveTest 88790 = true := by kernel_check_true
private theorem target88790 : target (flat 88790) = 36213 := of_decide_eq_true (by kernel_check_true)

private theorem move88791 : moveTest 88791 = true := by kernel_check_true
private theorem target88791 : target (flat 88791) = 36195 := of_decide_eq_true (by kernel_check_true)

private theorem move88792 : moveTest 88792 = true := by kernel_check_true
private theorem target88792 : target (flat 88792) = 36128 := of_decide_eq_true (by kernel_check_true)

private theorem move88793 : moveTest 88793 = true := by kernel_check_true
private theorem target88793 : target (flat 88793) = 36191 := of_decide_eq_true (by kernel_check_true)

private theorem move88794 : moveTest 88794 = true := by kernel_check_true
private theorem target88794 : target (flat 88794) = 36195 := of_decide_eq_true (by kernel_check_true)

private theorem move88795 : moveTest 88795 = true := by kernel_check_true
private theorem target88795 : target (flat 88795) = 36210 := of_decide_eq_true (by kernel_check_true)

private theorem move88796 : moveTest 88796 = true := by kernel_check_true
private theorem target88796 : target (flat 88796) = 36132 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 88781 ≤ a) (hi : a < 88797) :
    CheckedAddress a := by
  have choice : a = 88781 ∨ a = 88782 ∨ a = 88783 ∨ a = 88784 ∨ a = 88785 ∨ a = 88786 ∨ a = 88787 ∨ a = 88788 ∨ a = 88789 ∨ a = 88790 ∨ a = 88791 ∨ a = 88792 ∨ a = 88793 ∨ a = 88794 ∨ a = 88795 ∨ a = 88796 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88781]
    exact ⟨move88781, price36131⟩
  · unfold CheckedAddress
    rw [target88782]
    exact ⟨move88782, price36196⟩
  · unfold CheckedAddress
    rw [target88783]
    exact ⟨move88783, price36206⟩
  · unfold CheckedAddress
    rw [target88784]
    exact ⟨move88784, price36117⟩
  · unfold CheckedAddress
    rw [target88785]
    exact ⟨move88785, price36127⟩
  · unfold CheckedAddress
    rw [target88786]
    exact ⟨move88786, price36131⟩
  · unfold CheckedAddress
    rw [target88787]
    exact ⟨move88787, price36213⟩
  · unfold CheckedAddress
    rw [target88788]
    exact ⟨move88788, price36145⟩
  · unfold CheckedAddress
    rw [target88789]
    exact ⟨move88789, price36209⟩
  · unfold CheckedAddress
    rw [target88790]
    exact ⟨move88790, price36213⟩
  · unfold CheckedAddress
    rw [target88791]
    exact ⟨move88791, price36195⟩
  · unfold CheckedAddress
    rw [target88792]
    exact ⟨move88792, price36128⟩
  · unfold CheckedAddress
    rw [target88793]
    exact ⟨move88793, price36191⟩
  · unfold CheckedAddress
    rw [target88794]
    exact ⟨move88794, price36195⟩
  · unfold CheckedAddress
    rw [target88795]
    exact ⟨move88795, price36210⟩
  · unfold CheckedAddress
    rw [target88796]
    exact ⟨move88796, price36132⟩

end Levine.RankThreeLowCharts.Chart637
