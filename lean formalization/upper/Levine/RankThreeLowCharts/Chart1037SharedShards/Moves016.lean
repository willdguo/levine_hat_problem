import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106735 : moveTest 106735 = true := by kernel_check_true
private theorem target106735 : target (flat 106735) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106736 : moveTest 106736 = true := by kernel_check_true
private theorem target106736 : target (flat 106736) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106737 : moveTest 106737 = true := by kernel_check_true
private theorem target106737 : target (flat 106737) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106738 : moveTest 106738 = true := by kernel_check_true
private theorem target106738 : target (flat 106738) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106739 : moveTest 106739 = true := by kernel_check_true
private theorem target106739 : target (flat 106739) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106740 : moveTest 106740 = true := by kernel_check_true
private theorem target106740 : target (flat 106740) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106741 : moveTest 106741 = true := by kernel_check_true
private theorem target106741 : target (flat 106741) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106742 : moveTest 106742 = true := by kernel_check_true
private theorem target106742 : target (flat 106742) = 45338 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 106735 ≤ a) (hi : a < 106743) :
    CheckedAddress a := by
  have choice : a = 106735 ∨ a = 106736 ∨ a = 106737 ∨ a = 106738 ∨ a = 106739 ∨ a = 106740 ∨ a = 106741 ∨ a = 106742 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106735]
    exact ⟨move106735, price45344⟩
  · unfold CheckedAddress
    rw [target106736]
    exact ⟨move106736, price45346⟩
  · unfold CheckedAddress
    rw [target106737]
    exact ⟨move106737, price45331⟩
  · unfold CheckedAddress
    rw [target106738]
    exact ⟨move106738, price45347⟩
  · unfold CheckedAddress
    rw [target106739]
    exact ⟨move106739, price45343⟩
  · unfold CheckedAddress
    rw [target106740]
    exact ⟨move106740, price45328⟩
  · unfold CheckedAddress
    rw [target106741]
    exact ⟨move106741, price45345⟩
  · unfold CheckedAddress
    rw [target106742]
    exact ⟨move106742, price45338⟩

end Levine.RankThreeLowCharts.Chart1037
