import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68611 : moveTest 68611 = true := by kernel_check_true
private theorem target68611 : target (flat 68611) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68612 : moveTest 68612 = true := by kernel_check_true
private theorem target68612 : target (flat 68612) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68613 : moveTest 68613 = true := by kernel_check_true
private theorem target68613 : target (flat 68613) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68614 : moveTest 68614 = true := by kernel_check_true
private theorem target68614 : target (flat 68614) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68615 : moveTest 68615 = true := by kernel_check_true
private theorem target68615 : target (flat 68615) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68616 : moveTest 68616 = true := by kernel_check_true
private theorem target68616 : target (flat 68616) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68617 : moveTest 68617 = true := by kernel_check_true
private theorem target68617 : target (flat 68617) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68618 : moveTest 68618 = true := by kernel_check_true
private theorem target68618 : target (flat 68618) = 24108 := of_decide_eq_true (by kernel_check_true)

theorem moves77 (a : ℕ) (lo : 68611 ≤ a) (hi : a < 68619) :
    CheckedAddress a := by
  have choice : a = 68611 ∨ a = 68612 ∨ a = 68613 ∨ a = 68614 ∨ a = 68615 ∨ a = 68616 ∨ a = 68617 ∨ a = 68618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68611]
    exact ⟨move68611, price24110⟩
  · unfold CheckedAddress
    rw [target68612]
    exact ⟨move68612, price24107⟩
  · unfold CheckedAddress
    rw [target68613]
    exact ⟨move68613, price24107⟩
  · unfold CheckedAddress
    rw [target68614]
    exact ⟨move68614, price24091⟩
  · unfold CheckedAddress
    rw [target68615]
    exact ⟨move68615, price24091⟩
  · unfold CheckedAddress
    rw [target68616]
    exact ⟨move68616, price24085⟩
  · unfold CheckedAddress
    rw [target68617]
    exact ⟨move68617, price24110⟩
  · unfold CheckedAddress
    rw [target68618]
    exact ⟨move68618, price24108⟩

end Levine.RankThreeLowCharts.Chart428
