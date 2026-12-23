import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80312 : moveTest 80312 = true := by kernel_check_true
private theorem target80312 : target (flat 80312) = 30764 := of_decide_eq_true (by kernel_check_true)

private theorem move80313 : moveTest 80313 = true := by kernel_check_true
private theorem target80313 : target (flat 80313) = 30750 := of_decide_eq_true (by kernel_check_true)

private theorem move80314 : moveTest 80314 = true := by kernel_check_true
private theorem target80314 : target (flat 80314) = 30748 := of_decide_eq_true (by kernel_check_true)

private theorem move80315 : moveTest 80315 = true := by kernel_check_true
private theorem target80315 : target (flat 80315) = 30763 := of_decide_eq_true (by kernel_check_true)

private theorem move80316 : moveTest 80316 = true := by kernel_check_true
private theorem target80316 : target (flat 80316) = 30748 := of_decide_eq_true (by kernel_check_true)

private theorem move80317 : moveTest 80317 = true := by kernel_check_true
private theorem target80317 : target (flat 80317) = 30764 := of_decide_eq_true (by kernel_check_true)

private theorem move80318 : moveTest 80318 = true := by kernel_check_true
private theorem target80318 : target (flat 80318) = 30736 := of_decide_eq_true (by kernel_check_true)

private theorem move80319 : moveTest 80319 = true := by kernel_check_true
private theorem target80319 : target (flat 80319) = 30779 := of_decide_eq_true (by kernel_check_true)

private theorem move80320 : moveTest 80320 = true := by kernel_check_true
private theorem target80320 : target (flat 80320) = 30777 := of_decide_eq_true (by kernel_check_true)

private theorem move80321 : moveTest 80321 = true := by kernel_check_true
private theorem target80321 : target (flat 80321) = 30771 := of_decide_eq_true (by kernel_check_true)

private theorem move80322 : moveTest 80322 = true := by kernel_check_true
private theorem target80322 : target (flat 80322) = 30734 := of_decide_eq_true (by kernel_check_true)

private theorem move80323 : moveTest 80323 = true := by kernel_check_true
private theorem target80323 : target (flat 80323) = 30774 := of_decide_eq_true (by kernel_check_true)

private theorem move80324 : moveTest 80324 = true := by kernel_check_true
private theorem target80324 : target (flat 80324) = 30771 := of_decide_eq_true (by kernel_check_true)

private theorem move80325 : moveTest 80325 = true := by kernel_check_true
private theorem target80325 : target (flat 80325) = 30777 := of_decide_eq_true (by kernel_check_true)

private theorem move80326 : moveTest 80326 = true := by kernel_check_true
private theorem target80326 : target (flat 80326) = 30759 := of_decide_eq_true (by kernel_check_true)

private theorem move80327 : moveTest 80327 = true := by kernel_check_true
private theorem target80327 : target (flat 80327) = 30745 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 80312 ≤ a) (hi : a < 80328) :
    CheckedAddress a := by
  have choice : a = 80312 ∨ a = 80313 ∨ a = 80314 ∨ a = 80315 ∨ a = 80316 ∨ a = 80317 ∨ a = 80318 ∨ a = 80319 ∨ a = 80320 ∨ a = 80321 ∨ a = 80322 ∨ a = 80323 ∨ a = 80324 ∨ a = 80325 ∨ a = 80326 ∨ a = 80327 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80312]
    exact ⟨move80312, price30764⟩
  · unfold CheckedAddress
    rw [target80313]
    exact ⟨move80313, price30750⟩
  · unfold CheckedAddress
    rw [target80314]
    exact ⟨move80314, price30748⟩
  · unfold CheckedAddress
    rw [target80315]
    exact ⟨move80315, price30763⟩
  · unfold CheckedAddress
    rw [target80316]
    exact ⟨move80316, price30748⟩
  · unfold CheckedAddress
    rw [target80317]
    exact ⟨move80317, price30764⟩
  · unfold CheckedAddress
    rw [target80318]
    exact ⟨move80318, price30736⟩
  · unfold CheckedAddress
    rw [target80319]
    exact ⟨move80319, price30779⟩
  · unfold CheckedAddress
    rw [target80320]
    exact ⟨move80320, price30777⟩
  · unfold CheckedAddress
    rw [target80321]
    exact ⟨move80321, price30771⟩
  · unfold CheckedAddress
    rw [target80322]
    exact ⟨move80322, price30734⟩
  · unfold CheckedAddress
    rw [target80323]
    exact ⟨move80323, price30774⟩
  · unfold CheckedAddress
    rw [target80324]
    exact ⟨move80324, price30771⟩
  · unfold CheckedAddress
    rw [target80325]
    exact ⟨move80325, price30777⟩
  · unfold CheckedAddress
    rw [target80326]
    exact ⟨move80326, price30759⟩
  · unfold CheckedAddress
    rw [target80327]
    exact ⟨move80327, price30745⟩

end Levine.RankThreeLowCharts.Chart509
