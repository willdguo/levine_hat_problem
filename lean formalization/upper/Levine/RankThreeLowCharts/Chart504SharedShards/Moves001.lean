import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79688 : moveTest 79688 = true := by kernel_check_true
private theorem target79688 : target (flat 79688) = 30604 := of_decide_eq_true (by kernel_check_true)

private theorem move79689 : moveTest 79689 = true := by kernel_check_true
private theorem target79689 : target (flat 79689) = 30604 := of_decide_eq_true (by kernel_check_true)

private theorem move79690 : moveTest 79690 = true := by kernel_check_true
private theorem target79690 : target (flat 79690) = 30608 := of_decide_eq_true (by kernel_check_true)

private theorem move79691 : moveTest 79691 = true := by kernel_check_true
private theorem target79691 : target (flat 79691) = 30608 := of_decide_eq_true (by kernel_check_true)

private theorem move79692 : moveTest 79692 = true := by kernel_check_true
private theorem target79692 : target (flat 79692) = 30607 := of_decide_eq_true (by kernel_check_true)

private theorem move79693 : moveTest 79693 = true := by kernel_check_true
private theorem target79693 : target (flat 79693) = 30607 := of_decide_eq_true (by kernel_check_true)

private theorem move79694 : moveTest 79694 = true := by kernel_check_true
private theorem target79694 : target (flat 79694) = 30615 := of_decide_eq_true (by kernel_check_true)

private theorem move79695 : moveTest 79695 = true := by kernel_check_true
private theorem target79695 : target (flat 79695) = 30615 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 79688 ≤ a) (hi : a < 79696) :
    CheckedAddress a := by
  have choice : a = 79688 ∨ a = 79689 ∨ a = 79690 ∨ a = 79691 ∨ a = 79692 ∨ a = 79693 ∨ a = 79694 ∨ a = 79695 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79688]
    exact ⟨move79688, price30604⟩
  · unfold CheckedAddress
    rw [target79689]
    exact ⟨move79689, price30604⟩
  · unfold CheckedAddress
    rw [target79690]
    exact ⟨move79690, price30608⟩
  · unfold CheckedAddress
    rw [target79691]
    exact ⟨move79691, price30608⟩
  · unfold CheckedAddress
    rw [target79692]
    exact ⟨move79692, price30607⟩
  · unfold CheckedAddress
    rw [target79693]
    exact ⟨move79693, price30607⟩
  · unfold CheckedAddress
    rw [target79694]
    exact ⟨move79694, price30615⟩
  · unfold CheckedAddress
    rw [target79695]
    exact ⟨move79695, price30615⟩

end Levine.RankThreeLowCharts.Chart504
