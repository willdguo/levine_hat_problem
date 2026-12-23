import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104834 : moveTest 104834 = true := by kernel_check_true
private theorem target104834 : target (flat 104834) = 45138 := of_decide_eq_true (by kernel_check_true)

private theorem move104835 : moveTest 104835 = true := by kernel_check_true
private theorem target104835 : target (flat 104835) = 45168 := of_decide_eq_true (by kernel_check_true)

private theorem move104836 : moveTest 104836 = true := by kernel_check_true
private theorem target104836 : target (flat 104836) = 45126 := of_decide_eq_true (by kernel_check_true)

private theorem move104837 : moveTest 104837 = true := by kernel_check_true
private theorem target104837 : target (flat 104837) = 45133 := of_decide_eq_true (by kernel_check_true)

private theorem move104838 : moveTest 104838 = true := by kernel_check_true
private theorem target104838 : target (flat 104838) = 45161 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 104834 ≤ a) (hi : a < 104839) :
    CheckedAddress a := by
  have choice : a = 104834 ∨ a = 104835 ∨ a = 104836 ∨ a = 104837 ∨ a = 104838 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104834]
    exact ⟨move104834, price45138⟩
  · unfold CheckedAddress
    rw [target104835]
    exact ⟨move104835, price45168⟩
  · unfold CheckedAddress
    rw [target104836]
    exact ⟨move104836, price45126⟩
  · unfold CheckedAddress
    rw [target104837]
    exact ⟨move104837, price45133⟩
  · unfold CheckedAddress
    rw [target104838]
    exact ⟨move104838, price45161⟩

end Levine.RankThreeLowCharts.Chart1027
