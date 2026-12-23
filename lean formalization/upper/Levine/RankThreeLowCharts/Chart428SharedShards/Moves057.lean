import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68451 : moveTest 68451 = true := by kernel_check_true
private theorem target68451 : target (flat 68451) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68452 : moveTest 68452 = true := by kernel_check_true
private theorem target68452 : target (flat 68452) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68453 : moveTest 68453 = true := by kernel_check_true
private theorem target68453 : target (flat 68453) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68454 : moveTest 68454 = true := by kernel_check_true
private theorem target68454 : target (flat 68454) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68455 : moveTest 68455 = true := by kernel_check_true
private theorem target68455 : target (flat 68455) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68456 : moveTest 68456 = true := by kernel_check_true
private theorem target68456 : target (flat 68456) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68457 : moveTest 68457 = true := by kernel_check_true
private theorem target68457 : target (flat 68457) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68458 : moveTest 68458 = true := by kernel_check_true
private theorem target68458 : target (flat 68458) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves57 (a : ℕ) (lo : 68451 ≤ a) (hi : a < 68459) :
    CheckedAddress a := by
  have choice : a = 68451 ∨ a = 68452 ∨ a = 68453 ∨ a = 68454 ∨ a = 68455 ∨ a = 68456 ∨ a = 68457 ∨ a = 68458 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68451]
    exact ⟨move68451, price24083⟩
  · unfold CheckedAddress
    rw [target68452]
    exact ⟨move68452, price24085⟩
  · unfold CheckedAddress
    rw [target68453]
    exact ⟨move68453, price24091⟩
  · unfold CheckedAddress
    rw [target68454]
    exact ⟨move68454, price24091⟩
  · unfold CheckedAddress
    rw [target68455]
    exact ⟨move68455, price24107⟩
  · unfold CheckedAddress
    rw [target68456]
    exact ⟨move68456, price24107⟩
  · unfold CheckedAddress
    rw [target68457]
    exact ⟨move68457, price24108⟩
  · unfold CheckedAddress
    rw [target68458]
    exact ⟨move68458, price24108⟩

end Levine.RankThreeLowCharts.Chart428
