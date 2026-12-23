import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106847 : moveTest 106847 = true := by kernel_check_true
private theorem target106847 : target (flat 106847) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106848 : moveTest 106848 = true := by kernel_check_true
private theorem target106848 : target (flat 106848) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106849 : moveTest 106849 = true := by kernel_check_true
private theorem target106849 : target (flat 106849) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106850 : moveTest 106850 = true := by kernel_check_true
private theorem target106850 : target (flat 106850) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106851 : moveTest 106851 = true := by kernel_check_true
private theorem target106851 : target (flat 106851) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106852 : moveTest 106852 = true := by kernel_check_true
private theorem target106852 : target (flat 106852) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106853 : moveTest 106853 = true := by kernel_check_true
private theorem target106853 : target (flat 106853) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106854 : moveTest 106854 = true := by kernel_check_true
private theorem target106854 : target (flat 106854) = 45324 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 106847 ≤ a) (hi : a < 106855) :
    CheckedAddress a := by
  have choice : a = 106847 ∨ a = 106848 ∨ a = 106849 ∨ a = 106850 ∨ a = 106851 ∨ a = 106852 ∨ a = 106853 ∨ a = 106854 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106847]
    exact ⟨move106847, price45325⟩
  · unfold CheckedAddress
    rw [target106848]
    exact ⟨move106848, price45342⟩
  · unfold CheckedAddress
    rw [target106849]
    exact ⟨move106849, price45340⟩
  · unfold CheckedAddress
    rw [target106850]
    exact ⟨move106850, price45331⟩
  · unfold CheckedAddress
    rw [target106851]
    exact ⟨move106851, price45324⟩
  · unfold CheckedAddress
    rw [target106852]
    exact ⟨move106852, price45327⟩
  · unfold CheckedAddress
    rw [target106853]
    exact ⟨move106853, price45327⟩
  · unfold CheckedAddress
    rw [target106854]
    exact ⟨move106854, price45324⟩

end Levine.RankThreeLowCharts.Chart1037
