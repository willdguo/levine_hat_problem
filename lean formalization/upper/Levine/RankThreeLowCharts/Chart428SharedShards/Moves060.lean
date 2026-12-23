import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68475 : moveTest 68475 = true := by kernel_check_true
private theorem target68475 : target (flat 68475) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68476 : moveTest 68476 = true := by kernel_check_true
private theorem target68476 : target (flat 68476) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68477 : moveTest 68477 = true := by kernel_check_true
private theorem target68477 : target (flat 68477) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68478 : moveTest 68478 = true := by kernel_check_true
private theorem target68478 : target (flat 68478) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68479 : moveTest 68479 = true := by kernel_check_true
private theorem target68479 : target (flat 68479) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68480 : moveTest 68480 = true := by kernel_check_true
private theorem target68480 : target (flat 68480) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68481 : moveTest 68481 = true := by kernel_check_true
private theorem target68481 : target (flat 68481) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68482 : moveTest 68482 = true := by kernel_check_true
private theorem target68482 : target (flat 68482) = 24109 := of_decide_eq_true (by kernel_check_true)

theorem moves60 (a : ℕ) (lo : 68475 ≤ a) (hi : a < 68483) :
    CheckedAddress a := by
  have choice : a = 68475 ∨ a = 68476 ∨ a = 68477 ∨ a = 68478 ∨ a = 68479 ∨ a = 68480 ∨ a = 68481 ∨ a = 68482 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68475]
    exact ⟨move68475, price24110⟩
  · unfold CheckedAddress
    rw [target68476]
    exact ⟨move68476, price24108⟩
  · unfold CheckedAddress
    rw [target68477]
    exact ⟨move68477, price24108⟩
  · unfold CheckedAddress
    rw [target68478]
    exact ⟨move68478, price24083⟩
  · unfold CheckedAddress
    rw [target68479]
    exact ⟨move68479, price24110⟩
  · unfold CheckedAddress
    rw [target68480]
    exact ⟨move68480, price24107⟩
  · unfold CheckedAddress
    rw [target68481]
    exact ⟨move68481, price24107⟩
  · unfold CheckedAddress
    rw [target68482]
    exact ⟨move68482, price24109⟩

end Levine.RankThreeLowCharts.Chart428
