import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98546 : moveTest 98546 = true := by kernel_check_true
private theorem target98546 : target (flat 98546) = 41947 := of_decide_eq_true (by kernel_check_true)

private theorem move98547 : moveTest 98547 = true := by kernel_check_true
private theorem target98547 : target (flat 98547) = 41938 := of_decide_eq_true (by kernel_check_true)

private theorem move98548 : moveTest 98548 = true := by kernel_check_true
private theorem target98548 : target (flat 98548) = 41953 := of_decide_eq_true (by kernel_check_true)

private theorem move98549 : moveTest 98549 = true := by kernel_check_true
private theorem target98549 : target (flat 98549) = 41951 := of_decide_eq_true (by kernel_check_true)

private theorem move98550 : moveTest 98550 = true := by kernel_check_true
private theorem target98550 : target (flat 98550) = 41952 := of_decide_eq_true (by kernel_check_true)

private theorem move98551 : moveTest 98551 = true := by kernel_check_true
private theorem target98551 : target (flat 98551) = 41948 := of_decide_eq_true (by kernel_check_true)

private theorem move98552 : moveTest 98552 = true := by kernel_check_true
private theorem target98552 : target (flat 98552) = 41920 := of_decide_eq_true (by kernel_check_true)

private theorem move98553 : moveTest 98553 = true := by kernel_check_true
private theorem target98553 : target (flat 98553) = 41921 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 98546 ≤ a) (hi : a < 98554) :
    CheckedAddress a := by
  have choice : a = 98546 ∨ a = 98547 ∨ a = 98548 ∨ a = 98549 ∨ a = 98550 ∨ a = 98551 ∨ a = 98552 ∨ a = 98553 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98546]
    exact ⟨move98546, price41947⟩
  · unfold CheckedAddress
    rw [target98547]
    exact ⟨move98547, price41938⟩
  · unfold CheckedAddress
    rw [target98548]
    exact ⟨move98548, price41953⟩
  · unfold CheckedAddress
    rw [target98549]
    exact ⟨move98549, price41951⟩
  · unfold CheckedAddress
    rw [target98550]
    exact ⟨move98550, price41952⟩
  · unfold CheckedAddress
    rw [target98551]
    exact ⟨move98551, price41948⟩
  · unfold CheckedAddress
    rw [target98552]
    exact ⟨move98552, price41920⟩
  · unfold CheckedAddress
    rw [target98553]
    exact ⟨move98553, price41921⟩

end Levine.RankThreeLowCharts.Chart826
