import Levine.RankThreeLowCharts.Chart484SharedShards.Input
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart484SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77703 : moveTest 77703 = true := by kernel_check_true
private theorem target77703 : target (flat 77703) = 29685 := of_decide_eq_true (by kernel_check_true)

private theorem move77704 : moveTest 77704 = true := by kernel_check_true
private theorem target77704 : target (flat 77704) = 29681 := of_decide_eq_true (by kernel_check_true)

private theorem move77705 : moveTest 77705 = true := by kernel_check_true
private theorem target77705 : target (flat 77705) = 29678 := of_decide_eq_true (by kernel_check_true)

private theorem move77706 : moveTest 77706 = true := by kernel_check_true
private theorem target77706 : target (flat 77706) = 29686 := of_decide_eq_true (by kernel_check_true)

private theorem move77707 : moveTest 77707 = true := by kernel_check_true
private theorem target77707 : target (flat 77707) = 29682 := of_decide_eq_true (by kernel_check_true)

private theorem move77708 : moveTest 77708 = true := by kernel_check_true
private theorem target77708 : target (flat 77708) = 29687 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 77703 ≤ a) (hi : a < 77709) :
    CheckedAddress a := by
  have choice : a = 77703 ∨ a = 77704 ∨ a = 77705 ∨ a = 77706 ∨ a = 77707 ∨ a = 77708 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77703]
    exact ⟨move77703, price29685⟩
  · unfold CheckedAddress
    rw [target77704]
    exact ⟨move77704, price29681⟩
  · unfold CheckedAddress
    rw [target77705]
    exact ⟨move77705, price29678⟩
  · unfold CheckedAddress
    rw [target77706]
    exact ⟨move77706, price29686⟩
  · unfold CheckedAddress
    rw [target77707]
    exact ⟨move77707, price29682⟩
  · unfold CheckedAddress
    rw [target77708]
    exact ⟨move77708, price29687⟩

end Levine.RankThreeLowCharts.Chart484
