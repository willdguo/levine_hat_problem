import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106679 : moveTest 106679 = true := by kernel_check_true
private theorem target106679 : target (flat 106679) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106680 : moveTest 106680 = true := by kernel_check_true
private theorem target106680 : target (flat 106680) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106681 : moveTest 106681 = true := by kernel_check_true
private theorem target106681 : target (flat 106681) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106682 : moveTest 106682 = true := by kernel_check_true
private theorem target106682 : target (flat 106682) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106683 : moveTest 106683 = true := by kernel_check_true
private theorem target106683 : target (flat 106683) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106684 : moveTest 106684 = true := by kernel_check_true
private theorem target106684 : target (flat 106684) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106685 : moveTest 106685 = true := by kernel_check_true
private theorem target106685 : target (flat 106685) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106686 : moveTest 106686 = true := by kernel_check_true
private theorem target106686 : target (flat 106686) = 45333 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 106679 ≤ a) (hi : a < 106687) :
    CheckedAddress a := by
  have choice : a = 106679 ∨ a = 106680 ∨ a = 106681 ∨ a = 106682 ∨ a = 106683 ∨ a = 106684 ∨ a = 106685 ∨ a = 106686 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106679]
    exact ⟨move106679, price45327⟩
  · unfold CheckedAddress
    rw [target106680]
    exact ⟨move106680, price45324⟩
  · unfold CheckedAddress
    rw [target106681]
    exact ⟨move106681, price45331⟩
  · unfold CheckedAddress
    rw [target106682]
    exact ⟨move106682, price45341⟩
  · unfold CheckedAddress
    rw [target106683]
    exact ⟨move106683, price45341⟩
  · unfold CheckedAddress
    rw [target106684]
    exact ⟨move106684, price45348⟩
  · unfold CheckedAddress
    rw [target106685]
    exact ⟨move106685, price45339⟩
  · unfold CheckedAddress
    rw [target106686]
    exact ⟨move106686, price45333⟩

end Levine.RankThreeLowCharts.Chart1037
