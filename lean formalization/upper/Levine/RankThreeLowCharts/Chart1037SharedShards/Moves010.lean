import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106687 : moveTest 106687 = true := by kernel_check_true
private theorem target106687 : target (flat 106687) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106688 : moveTest 106688 = true := by kernel_check_true
private theorem target106688 : target (flat 106688) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106689 : moveTest 106689 = true := by kernel_check_true
private theorem target106689 : target (flat 106689) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106690 : moveTest 106690 = true := by kernel_check_true
private theorem target106690 : target (flat 106690) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106691 : moveTest 106691 = true := by kernel_check_true
private theorem target106691 : target (flat 106691) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106692 : moveTest 106692 = true := by kernel_check_true
private theorem target106692 : target (flat 106692) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106693 : moveTest 106693 = true := by kernel_check_true
private theorem target106693 : target (flat 106693) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106694 : moveTest 106694 = true := by kernel_check_true
private theorem target106694 : target (flat 106694) = 45331 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 106687 ≤ a) (hi : a < 106695) :
    CheckedAddress a := by
  have choice : a = 106687 ∨ a = 106688 ∨ a = 106689 ∨ a = 106690 ∨ a = 106691 ∨ a = 106692 ∨ a = 106693 ∨ a = 106694 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106687]
    exact ⟨move106687, price45329⟩
  · unfold CheckedAddress
    rw [target106688]
    exact ⟨move106688, price45337⟩
  · unfold CheckedAddress
    rw [target106689]
    exact ⟨move106689, price45337⟩
  · unfold CheckedAddress
    rw [target106690]
    exact ⟨move106690, price45330⟩
  · unfold CheckedAddress
    rw [target106691]
    exact ⟨move106691, price45332⟩
  · unfold CheckedAddress
    rw [target106692]
    exact ⟨move106692, price45356⟩
  · unfold CheckedAddress
    rw [target106693]
    exact ⟨move106693, price45333⟩
  · unfold CheckedAddress
    rw [target106694]
    exact ⟨move106694, price45331⟩

end Levine.RankThreeLowCharts.Chart1037
