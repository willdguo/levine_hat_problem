import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68507 : moveTest 68507 = true := by kernel_check_true
private theorem target68507 : target (flat 68507) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68508 : moveTest 68508 = true := by kernel_check_true
private theorem target68508 : target (flat 68508) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68509 : moveTest 68509 = true := by kernel_check_true
private theorem target68509 : target (flat 68509) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68510 : moveTest 68510 = true := by kernel_check_true
private theorem target68510 : target (flat 68510) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68511 : moveTest 68511 = true := by kernel_check_true
private theorem target68511 : target (flat 68511) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68512 : moveTest 68512 = true := by kernel_check_true
private theorem target68512 : target (flat 68512) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68513 : moveTest 68513 = true := by kernel_check_true
private theorem target68513 : target (flat 68513) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68514 : moveTest 68514 = true := by kernel_check_true
private theorem target68514 : target (flat 68514) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves64 (a : ℕ) (lo : 68507 ≤ a) (hi : a < 68515) :
    CheckedAddress a := by
  have choice : a = 68507 ∨ a = 68508 ∨ a = 68509 ∨ a = 68510 ∨ a = 68511 ∨ a = 68512 ∨ a = 68513 ∨ a = 68514 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68507]
    exact ⟨move68507, price24090⟩
  · unfold CheckedAddress
    rw [target68508]
    exact ⟨move68508, price24090⟩
  · unfold CheckedAddress
    rw [target68509]
    exact ⟨move68509, price24086⟩
  · unfold CheckedAddress
    rw [target68510]
    exact ⟨move68510, price24084⟩
  · unfold CheckedAddress
    rw [target68511]
    exact ⟨move68511, price24107⟩
  · unfold CheckedAddress
    rw [target68512]
    exact ⟨move68512, price24107⟩
  · unfold CheckedAddress
    rw [target68513]
    exact ⟨move68513, price24108⟩
  · unfold CheckedAddress
    rw [target68514]
    exact ⟨move68514, price24108⟩

end Levine.RankThreeLowCharts.Chart428
