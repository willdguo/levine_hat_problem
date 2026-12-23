import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62733 : moveTest 62733 = true := by kernel_check_true
private theorem target62733 : target (flat 62733) = 21235 := of_decide_eq_true (by kernel_check_true)

private theorem move62734 : moveTest 62734 = true := by kernel_check_true
private theorem target62734 : target (flat 62734) = 21246 := of_decide_eq_true (by kernel_check_true)

private theorem move62735 : moveTest 62735 = true := by kernel_check_true
private theorem target62735 : target (flat 62735) = 21238 := of_decide_eq_true (by kernel_check_true)

private theorem move62736 : moveTest 62736 = true := by kernel_check_true
private theorem target62736 : target (flat 62736) = 21239 := of_decide_eq_true (by kernel_check_true)

private theorem move62737 : moveTest 62737 = true := by kernel_check_true
private theorem target62737 : target (flat 62737) = 21248 := of_decide_eq_true (by kernel_check_true)

private theorem move62738 : moveTest 62738 = true := by kernel_check_true
private theorem target62738 : target (flat 62738) = 21200 := of_decide_eq_true (by kernel_check_true)

private theorem move62739 : moveTest 62739 = true := by kernel_check_true
private theorem target62739 : target (flat 62739) = 21200 := of_decide_eq_true (by kernel_check_true)

private theorem move62740 : moveTest 62740 = true := by kernel_check_true
private theorem target62740 : target (flat 62740) = 21218 := of_decide_eq_true (by kernel_check_true)

private theorem move62741 : moveTest 62741 = true := by kernel_check_true
private theorem target62741 : target (flat 62741) = 21210 := of_decide_eq_true (by kernel_check_true)

private theorem move62742 : moveTest 62742 = true := by kernel_check_true
private theorem target62742 : target (flat 62742) = 21210 := of_decide_eq_true (by kernel_check_true)

private theorem move62743 : moveTest 62743 = true := by kernel_check_true
private theorem target62743 : target (flat 62743) = 21222 := of_decide_eq_true (by kernel_check_true)

private theorem move62744 : moveTest 62744 = true := by kernel_check_true
private theorem target62744 : target (flat 62744) = 21244 := of_decide_eq_true (by kernel_check_true)

private theorem move62745 : moveTest 62745 = true := by kernel_check_true
private theorem target62745 : target (flat 62745) = 21243 := of_decide_eq_true (by kernel_check_true)

private theorem move62746 : moveTest 62746 = true := by kernel_check_true
private theorem target62746 : target (flat 62746) = 21238 := of_decide_eq_true (by kernel_check_true)

private theorem move62747 : moveTest 62747 = true := by kernel_check_true
private theorem target62747 : target (flat 62747) = 21229 := of_decide_eq_true (by kernel_check_true)

private theorem move62748 : moveTest 62748 = true := by kernel_check_true
private theorem target62748 : target (flat 62748) = 21240 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 62733 ≤ a) (hi : a < 62749) :
    CheckedAddress a := by
  have choice : a = 62733 ∨ a = 62734 ∨ a = 62735 ∨ a = 62736 ∨ a = 62737 ∨ a = 62738 ∨ a = 62739 ∨ a = 62740 ∨ a = 62741 ∨ a = 62742 ∨ a = 62743 ∨ a = 62744 ∨ a = 62745 ∨ a = 62746 ∨ a = 62747 ∨ a = 62748 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62733]
    exact ⟨move62733, price21235⟩
  · unfold CheckedAddress
    rw [target62734]
    exact ⟨move62734, price21246⟩
  · unfold CheckedAddress
    rw [target62735]
    exact ⟨move62735, price21238⟩
  · unfold CheckedAddress
    rw [target62736]
    exact ⟨move62736, price21239⟩
  · unfold CheckedAddress
    rw [target62737]
    exact ⟨move62737, price21248⟩
  · unfold CheckedAddress
    rw [target62738]
    exact ⟨move62738, price21200⟩
  · unfold CheckedAddress
    rw [target62739]
    exact ⟨move62739, price21200⟩
  · unfold CheckedAddress
    rw [target62740]
    exact ⟨move62740, price21218⟩
  · unfold CheckedAddress
    rw [target62741]
    exact ⟨move62741, price21210⟩
  · unfold CheckedAddress
    rw [target62742]
    exact ⟨move62742, price21210⟩
  · unfold CheckedAddress
    rw [target62743]
    exact ⟨move62743, price21222⟩
  · unfold CheckedAddress
    rw [target62744]
    exact ⟨move62744, price21244⟩
  · unfold CheckedAddress
    rw [target62745]
    exact ⟨move62745, price21243⟩
  · unfold CheckedAddress
    rw [target62746]
    exact ⟨move62746, price21238⟩
  · unfold CheckedAddress
    rw [target62747]
    exact ⟨move62747, price21229⟩
  · unfold CheckedAddress
    rw [target62748]
    exact ⟨move62748, price21240⟩

end Levine.RankThreeLowCharts.Chart364
