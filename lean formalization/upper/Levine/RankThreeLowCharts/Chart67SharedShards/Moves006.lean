import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27441 : moveTest 27441 = true := by kernel_check_true
private theorem target27441 : target (flat 27441) = 6601 := of_decide_eq_true (by kernel_check_true)

private theorem move27442 : moveTest 27442 = true := by kernel_check_true
private theorem target27442 : target (flat 27442) = 6655 := of_decide_eq_true (by kernel_check_true)

private theorem move27443 : moveTest 27443 = true := by kernel_check_true
private theorem target27443 : target (flat 27443) = 6648 := of_decide_eq_true (by kernel_check_true)

private theorem move27444 : moveTest 27444 = true := by kernel_check_true
private theorem target27444 : target (flat 27444) = 6634 := of_decide_eq_true (by kernel_check_true)

private theorem move27445 : moveTest 27445 = true := by kernel_check_true
private theorem target27445 : target (flat 27445) = 6621 := of_decide_eq_true (by kernel_check_true)

private theorem move27446 : moveTest 27446 = true := by kernel_check_true
private theorem target27446 : target (flat 27446) = 6571 := of_decide_eq_true (by kernel_check_true)

private theorem move27447 : moveTest 27447 = true := by kernel_check_true
private theorem target27447 : target (flat 27447) = 6595 := of_decide_eq_true (by kernel_check_true)

private theorem move27448 : moveTest 27448 = true := by kernel_check_true
private theorem target27448 : target (flat 27448) = 6649 := of_decide_eq_true (by kernel_check_true)

private theorem move27449 : moveTest 27449 = true := by kernel_check_true
private theorem target27449 : target (flat 27449) = 6635 := of_decide_eq_true (by kernel_check_true)

private theorem move27450 : moveTest 27450 = true := by kernel_check_true
private theorem target27450 : target (flat 27450) = 6617 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 27441 ≤ a) (hi : a < 27451) :
    CheckedAddress a := by
  have choice : a = 27441 ∨ a = 27442 ∨ a = 27443 ∨ a = 27444 ∨ a = 27445 ∨ a = 27446 ∨ a = 27447 ∨ a = 27448 ∨ a = 27449 ∨ a = 27450 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27441]
    exact ⟨move27441, price6601⟩
  · unfold CheckedAddress
    rw [target27442]
    exact ⟨move27442, price6655⟩
  · unfold CheckedAddress
    rw [target27443]
    exact ⟨move27443, price6648⟩
  · unfold CheckedAddress
    rw [target27444]
    exact ⟨move27444, price6634⟩
  · unfold CheckedAddress
    rw [target27445]
    exact ⟨move27445, price6621⟩
  · unfold CheckedAddress
    rw [target27446]
    exact ⟨move27446, price6571⟩
  · unfold CheckedAddress
    rw [target27447]
    exact ⟨move27447, price6595⟩
  · unfold CheckedAddress
    rw [target27448]
    exact ⟨move27448, price6649⟩
  · unfold CheckedAddress
    rw [target27449]
    exact ⟨move27449, price6635⟩
  · unfold CheckedAddress
    rw [target27450]
    exact ⟨move27450, price6617⟩

end Levine.RankThreeLowCharts.Chart67
