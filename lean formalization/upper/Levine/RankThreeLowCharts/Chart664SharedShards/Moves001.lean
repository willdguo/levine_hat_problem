import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89679 : moveTest 89679 = true := by kernel_check_true
private theorem target89679 : target (flat 89679) = 36725 := of_decide_eq_true (by kernel_check_true)

private theorem move89680 : moveTest 89680 = true := by kernel_check_true
private theorem target89680 : target (flat 89680) = 36715 := of_decide_eq_true (by kernel_check_true)

private theorem move89681 : moveTest 89681 = true := by kernel_check_true
private theorem target89681 : target (flat 89681) = 36701 := of_decide_eq_true (by kernel_check_true)

private theorem move89682 : moveTest 89682 = true := by kernel_check_true
private theorem target89682 : target (flat 89682) = 36723 := of_decide_eq_true (by kernel_check_true)

private theorem move89683 : moveTest 89683 = true := by kernel_check_true
private theorem target89683 : target (flat 89683) = 36720 := of_decide_eq_true (by kernel_check_true)

private theorem move89684 : moveTest 89684 = true := by kernel_check_true
private theorem target89684 : target (flat 89684) = 36749 := of_decide_eq_true (by kernel_check_true)

private theorem move89685 : moveTest 89685 = true := by kernel_check_true
private theorem target89685 : target (flat 89685) = 36705 := of_decide_eq_true (by kernel_check_true)

private theorem move89686 : moveTest 89686 = true := by kernel_check_true
private theorem target89686 : target (flat 89686) = 36740 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 89679 ≤ a) (hi : a < 89687) :
    CheckedAddress a := by
  have choice : a = 89679 ∨ a = 89680 ∨ a = 89681 ∨ a = 89682 ∨ a = 89683 ∨ a = 89684 ∨ a = 89685 ∨ a = 89686 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89679]
    exact ⟨move89679, price36725⟩
  · unfold CheckedAddress
    rw [target89680]
    exact ⟨move89680, price36715⟩
  · unfold CheckedAddress
    rw [target89681]
    exact ⟨move89681, price36701⟩
  · unfold CheckedAddress
    rw [target89682]
    exact ⟨move89682, price36723⟩
  · unfold CheckedAddress
    rw [target89683]
    exact ⟨move89683, price36720⟩
  · unfold CheckedAddress
    rw [target89684]
    exact ⟨move89684, price36749⟩
  · unfold CheckedAddress
    rw [target89685]
    exact ⟨move89685, price36705⟩
  · unfold CheckedAddress
    rw [target89686]
    exact ⟨move89686, price36740⟩

end Levine.RankThreeLowCharts.Chart664
