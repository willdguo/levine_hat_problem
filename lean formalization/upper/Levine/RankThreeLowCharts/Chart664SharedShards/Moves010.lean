import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89751 : moveTest 89751 = true := by kernel_check_true
private theorem target89751 : target (flat 89751) = 36726 := of_decide_eq_true (by kernel_check_true)

private theorem move89752 : moveTest 89752 = true := by kernel_check_true
private theorem target89752 : target (flat 89752) = 36728 := of_decide_eq_true (by kernel_check_true)

private theorem move89753 : moveTest 89753 = true := by kernel_check_true
private theorem target89753 : target (flat 89753) = 36735 := of_decide_eq_true (by kernel_check_true)

private theorem move89754 : moveTest 89754 = true := by kernel_check_true
private theorem target89754 : target (flat 89754) = 36733 := of_decide_eq_true (by kernel_check_true)

private theorem move89755 : moveTest 89755 = true := by kernel_check_true
private theorem target89755 : target (flat 89755) = 36735 := of_decide_eq_true (by kernel_check_true)

private theorem move89756 : moveTest 89756 = true := by kernel_check_true
private theorem target89756 : target (flat 89756) = 36704 := of_decide_eq_true (by kernel_check_true)

private theorem move89757 : moveTest 89757 = true := by kernel_check_true
private theorem target89757 : target (flat 89757) = 36739 := of_decide_eq_true (by kernel_check_true)

private theorem move89758 : moveTest 89758 = true := by kernel_check_true
private theorem target89758 : target (flat 89758) = 36729 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 89751 ≤ a) (hi : a < 89759) :
    CheckedAddress a := by
  have choice : a = 89751 ∨ a = 89752 ∨ a = 89753 ∨ a = 89754 ∨ a = 89755 ∨ a = 89756 ∨ a = 89757 ∨ a = 89758 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89751]
    exact ⟨move89751, price36726⟩
  · unfold CheckedAddress
    rw [target89752]
    exact ⟨move89752, price36728⟩
  · unfold CheckedAddress
    rw [target89753]
    exact ⟨move89753, price36735⟩
  · unfold CheckedAddress
    rw [target89754]
    exact ⟨move89754, price36733⟩
  · unfold CheckedAddress
    rw [target89755]
    exact ⟨move89755, price36735⟩
  · unfold CheckedAddress
    rw [target89756]
    exact ⟨move89756, price36704⟩
  · unfold CheckedAddress
    rw [target89757]
    exact ⟨move89757, price36739⟩
  · unfold CheckedAddress
    rw [target89758]
    exact ⟨move89758, price36729⟩

end Levine.RankThreeLowCharts.Chart664
