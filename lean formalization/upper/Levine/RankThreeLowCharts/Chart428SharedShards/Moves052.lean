import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68411 : moveTest 68411 = true := by kernel_check_true
private theorem target68411 : target (flat 68411) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68412 : moveTest 68412 = true := by kernel_check_true
private theorem target68412 : target (flat 68412) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68413 : moveTest 68413 = true := by kernel_check_true
private theorem target68413 : target (flat 68413) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68414 : moveTest 68414 = true := by kernel_check_true
private theorem target68414 : target (flat 68414) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68415 : moveTest 68415 = true := by kernel_check_true
private theorem target68415 : target (flat 68415) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68416 : moveTest 68416 = true := by kernel_check_true
private theorem target68416 : target (flat 68416) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68417 : moveTest 68417 = true := by kernel_check_true
private theorem target68417 : target (flat 68417) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68418 : moveTest 68418 = true := by kernel_check_true
private theorem target68418 : target (flat 68418) = 24107 := of_decide_eq_true (by kernel_check_true)

theorem moves52 (a : ℕ) (lo : 68411 ≤ a) (hi : a < 68419) :
    CheckedAddress a := by
  have choice : a = 68411 ∨ a = 68412 ∨ a = 68413 ∨ a = 68414 ∨ a = 68415 ∨ a = 68416 ∨ a = 68417 ∨ a = 68418 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68411]
    exact ⟨move68411, price24089⟩
  · unfold CheckedAddress
    rw [target68412]
    exact ⟨move68412, price24084⟩
  · unfold CheckedAddress
    rw [target68413]
    exact ⟨move68413, price24108⟩
  · unfold CheckedAddress
    rw [target68414]
    exact ⟨move68414, price24108⟩
  · unfold CheckedAddress
    rw [target68415]
    exact ⟨move68415, price24095⟩
  · unfold CheckedAddress
    rw [target68416]
    exact ⟨move68416, price24095⟩
  · unfold CheckedAddress
    rw [target68417]
    exact ⟨move68417, price24086⟩
  · unfold CheckedAddress
    rw [target68418]
    exact ⟨move68418, price24107⟩

end Levine.RankThreeLowCharts.Chart428
