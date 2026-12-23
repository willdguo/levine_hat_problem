import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106767 : moveTest 106767 = true := by kernel_check_true
private theorem target106767 : target (flat 106767) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106768 : moveTest 106768 = true := by kernel_check_true
private theorem target106768 : target (flat 106768) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106769 : moveTest 106769 = true := by kernel_check_true
private theorem target106769 : target (flat 106769) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106770 : moveTest 106770 = true := by kernel_check_true
private theorem target106770 : target (flat 106770) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106771 : moveTest 106771 = true := by kernel_check_true
private theorem target106771 : target (flat 106771) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106772 : moveTest 106772 = true := by kernel_check_true
private theorem target106772 : target (flat 106772) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106773 : moveTest 106773 = true := by kernel_check_true
private theorem target106773 : target (flat 106773) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106774 : moveTest 106774 = true := by kernel_check_true
private theorem target106774 : target (flat 106774) = 45329 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 106767 ≤ a) (hi : a < 106775) :
    CheckedAddress a := by
  have choice : a = 106767 ∨ a = 106768 ∨ a = 106769 ∨ a = 106770 ∨ a = 106771 ∨ a = 106772 ∨ a = 106773 ∨ a = 106774 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106767]
    exact ⟨move106767, price45337⟩
  · unfold CheckedAddress
    rw [target106768]
    exact ⟨move106768, price45337⟩
  · unfold CheckedAddress
    rw [target106769]
    exact ⟨move106769, price45338⟩
  · unfold CheckedAddress
    rw [target106770]
    exact ⟨move106770, price45325⟩
  · unfold CheckedAddress
    rw [target106771]
    exact ⟨move106771, price45328⟩
  · unfold CheckedAddress
    rw [target106772]
    exact ⟨move106772, price45342⟩
  · unfold CheckedAddress
    rw [target106773]
    exact ⟨move106773, price45340⟩
  · unfold CheckedAddress
    rw [target106774]
    exact ⟨move106774, price45329⟩

end Levine.RankThreeLowCharts.Chart1037
