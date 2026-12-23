import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29450 : moveTest 29450 = true := by kernel_check_true
private theorem target29450 : target (flat 29450) = 8420 := of_decide_eq_true (by kernel_check_true)

private theorem move29451 : moveTest 29451 = true := by kernel_check_true
private theorem target29451 : target (flat 29451) = 8420 := of_decide_eq_true (by kernel_check_true)

private theorem move29452 : moveTest 29452 = true := by kernel_check_true
private theorem target29452 : target (flat 29452) = 8395 := of_decide_eq_true (by kernel_check_true)

private theorem move29453 : moveTest 29453 = true := by kernel_check_true
private theorem target29453 : target (flat 29453) = 8426 := of_decide_eq_true (by kernel_check_true)

private theorem move29454 : moveTest 29454 = true := by kernel_check_true
private theorem target29454 : target (flat 29454) = 8395 := of_decide_eq_true (by kernel_check_true)

private theorem move29455 : moveTest 29455 = true := by kernel_check_true
private theorem target29455 : target (flat 29455) = 8426 := of_decide_eq_true (by kernel_check_true)

private theorem move29456 : moveTest 29456 = true := by kernel_check_true
private theorem target29456 : target (flat 29456) = 8387 := of_decide_eq_true (by kernel_check_true)

private theorem move29457 : moveTest 29457 = true := by kernel_check_true
private theorem target29457 : target (flat 29457) = 8414 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 29450 ≤ a) (hi : a < 29458) :
    CheckedAddress a := by
  have choice : a = 29450 ∨ a = 29451 ∨ a = 29452 ∨ a = 29453 ∨ a = 29454 ∨ a = 29455 ∨ a = 29456 ∨ a = 29457 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29450]
    exact ⟨move29450, price8420⟩
  · unfold CheckedAddress
    rw [target29451]
    exact ⟨move29451, price8420⟩
  · unfold CheckedAddress
    rw [target29452]
    exact ⟨move29452, price8395⟩
  · unfold CheckedAddress
    rw [target29453]
    exact ⟨move29453, price8426⟩
  · unfold CheckedAddress
    rw [target29454]
    exact ⟨move29454, price8395⟩
  · unfold CheckedAddress
    rw [target29455]
    exact ⟨move29455, price8426⟩
  · unfold CheckedAddress
    rw [target29456]
    exact ⟨move29456, price8387⟩
  · unfold CheckedAddress
    rw [target29457]
    exact ⟨move29457, price8414⟩

end Levine.RankThreeLowCharts.Chart80
