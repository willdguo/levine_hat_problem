import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68443 : moveTest 68443 = true := by kernel_check_true
private theorem target68443 : target (flat 68443) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68444 : moveTest 68444 = true := by kernel_check_true
private theorem target68444 : target (flat 68444) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68445 : moveTest 68445 = true := by kernel_check_true
private theorem target68445 : target (flat 68445) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68446 : moveTest 68446 = true := by kernel_check_true
private theorem target68446 : target (flat 68446) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68447 : moveTest 68447 = true := by kernel_check_true
private theorem target68447 : target (flat 68447) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68448 : moveTest 68448 = true := by kernel_check_true
private theorem target68448 : target (flat 68448) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68449 : moveTest 68449 = true := by kernel_check_true
private theorem target68449 : target (flat 68449) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68450 : moveTest 68450 = true := by kernel_check_true
private theorem target68450 : target (flat 68450) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves56 (a : ℕ) (lo : 68443 ≤ a) (hi : a < 68451) :
    CheckedAddress a := by
  have choice : a = 68443 ∨ a = 68444 ∨ a = 68445 ∨ a = 68446 ∨ a = 68447 ∨ a = 68448 ∨ a = 68449 ∨ a = 68450 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68443]
    exact ⟨move68443, price24108⟩
  · unfold CheckedAddress
    rw [target68444]
    exact ⟨move68444, price24110⟩
  · unfold CheckedAddress
    rw [target68445]
    exact ⟨move68445, price24110⟩
  · unfold CheckedAddress
    rw [target68446]
    exact ⟨move68446, price24109⟩
  · unfold CheckedAddress
    rw [target68447]
    exact ⟨move68447, price24109⟩
  · unfold CheckedAddress
    rw [target68448]
    exact ⟨move68448, price24093⟩
  · unfold CheckedAddress
    rw [target68449]
    exact ⟨move68449, price24088⟩
  · unfold CheckedAddress
    rw [target68450]
    exact ⟨move68450, price24088⟩

end Levine.RankThreeLowCharts.Chart428
