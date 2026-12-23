import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89687 : moveTest 89687 = true := by kernel_check_true
private theorem target89687 : target (flat 89687) = 36703 := of_decide_eq_true (by kernel_check_true)

private theorem move89688 : moveTest 89688 = true := by kernel_check_true
private theorem target89688 : target (flat 89688) = 36719 := of_decide_eq_true (by kernel_check_true)

private theorem move89689 : moveTest 89689 = true := by kernel_check_true
private theorem target89689 : target (flat 89689) = 36748 := of_decide_eq_true (by kernel_check_true)

private theorem move89690 : moveTest 89690 = true := by kernel_check_true
private theorem target89690 : target (flat 89690) = 36737 := of_decide_eq_true (by kernel_check_true)

private theorem move89691 : moveTest 89691 = true := by kernel_check_true
private theorem target89691 : target (flat 89691) = 36700 := of_decide_eq_true (by kernel_check_true)

private theorem move89692 : moveTest 89692 = true := by kernel_check_true
private theorem target89692 : target (flat 89692) = 36722 := of_decide_eq_true (by kernel_check_true)

private theorem move89693 : moveTest 89693 = true := by kernel_check_true
private theorem target89693 : target (flat 89693) = 36718 := of_decide_eq_true (by kernel_check_true)

private theorem move89694 : moveTest 89694 = true := by kernel_check_true
private theorem target89694 : target (flat 89694) = 36714 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 89687 ≤ a) (hi : a < 89695) :
    CheckedAddress a := by
  have choice : a = 89687 ∨ a = 89688 ∨ a = 89689 ∨ a = 89690 ∨ a = 89691 ∨ a = 89692 ∨ a = 89693 ∨ a = 89694 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89687]
    exact ⟨move89687, price36703⟩
  · unfold CheckedAddress
    rw [target89688]
    exact ⟨move89688, price36719⟩
  · unfold CheckedAddress
    rw [target89689]
    exact ⟨move89689, price36748⟩
  · unfold CheckedAddress
    rw [target89690]
    exact ⟨move89690, price36737⟩
  · unfold CheckedAddress
    rw [target89691]
    exact ⟨move89691, price36700⟩
  · unfold CheckedAddress
    rw [target89692]
    exact ⟨move89692, price36722⟩
  · unfold CheckedAddress
    rw [target89693]
    exact ⟨move89693, price36718⟩
  · unfold CheckedAddress
    rw [target89694]
    exact ⟨move89694, price36714⟩

end Levine.RankThreeLowCharts.Chart664
