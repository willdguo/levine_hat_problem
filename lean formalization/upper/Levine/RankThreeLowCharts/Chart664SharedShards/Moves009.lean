import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89743 : moveTest 89743 = true := by kernel_check_true
private theorem target89743 : target (flat 89743) = 36702 := of_decide_eq_true (by kernel_check_true)

private theorem move89744 : moveTest 89744 = true := by kernel_check_true
private theorem target89744 : target (flat 89744) = 36724 := of_decide_eq_true (by kernel_check_true)

private theorem move89745 : moveTest 89745 = true := by kernel_check_true
private theorem target89745 : target (flat 89745) = 36707 := of_decide_eq_true (by kernel_check_true)

private theorem move89746 : moveTest 89746 = true := by kernel_check_true
private theorem target89746 : target (flat 89746) = 36741 := of_decide_eq_true (by kernel_check_true)

private theorem move89747 : moveTest 89747 = true := by kernel_check_true
private theorem target89747 : target (flat 89747) = 36705 := of_decide_eq_true (by kernel_check_true)

private theorem move89748 : moveTest 89748 = true := by kernel_check_true
private theorem target89748 : target (flat 89748) = 36740 := of_decide_eq_true (by kernel_check_true)

private theorem move89749 : moveTest 89749 = true := by kernel_check_true
private theorem target89749 : target (flat 89749) = 36730 := of_decide_eq_true (by kernel_check_true)

private theorem move89750 : moveTest 89750 = true := by kernel_check_true
private theorem target89750 : target (flat 89750) = 36732 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 89743 ≤ a) (hi : a < 89751) :
    CheckedAddress a := by
  have choice : a = 89743 ∨ a = 89744 ∨ a = 89745 ∨ a = 89746 ∨ a = 89747 ∨ a = 89748 ∨ a = 89749 ∨ a = 89750 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89743]
    exact ⟨move89743, price36702⟩
  · unfold CheckedAddress
    rw [target89744]
    exact ⟨move89744, price36724⟩
  · unfold CheckedAddress
    rw [target89745]
    exact ⟨move89745, price36707⟩
  · unfold CheckedAddress
    rw [target89746]
    exact ⟨move89746, price36741⟩
  · unfold CheckedAddress
    rw [target89747]
    exact ⟨move89747, price36705⟩
  · unfold CheckedAddress
    rw [target89748]
    exact ⟨move89748, price36740⟩
  · unfold CheckedAddress
    rw [target89749]
    exact ⟨move89749, price36730⟩
  · unfold CheckedAddress
    rw [target89750]
    exact ⟨move89750, price36732⟩

end Levine.RankThreeLowCharts.Chart664
