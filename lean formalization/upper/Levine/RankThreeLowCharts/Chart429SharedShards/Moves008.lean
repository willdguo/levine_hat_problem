import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68795 : moveTest 68795 = true := by kernel_check_true
private theorem target68795 : target (flat 68795) = 24167 := of_decide_eq_true (by kernel_check_true)

private theorem move68796 : moveTest 68796 = true := by kernel_check_true
private theorem target68796 : target (flat 68796) = 24126 := of_decide_eq_true (by kernel_check_true)

private theorem move68797 : moveTest 68797 = true := by kernel_check_true
private theorem target68797 : target (flat 68797) = 24120 := of_decide_eq_true (by kernel_check_true)

private theorem move68798 : moveTest 68798 = true := by kernel_check_true
private theorem target68798 : target (flat 68798) = 24178 := of_decide_eq_true (by kernel_check_true)

private theorem move68799 : moveTest 68799 = true := by kernel_check_true
private theorem target68799 : target (flat 68799) = 24168 := of_decide_eq_true (by kernel_check_true)

private theorem move68800 : moveTest 68800 = true := by kernel_check_true
private theorem target68800 : target (flat 68800) = 24137 := of_decide_eq_true (by kernel_check_true)

private theorem move68801 : moveTest 68801 = true := by kernel_check_true
private theorem target68801 : target (flat 68801) = 24155 := of_decide_eq_true (by kernel_check_true)

private theorem move68802 : moveTest 68802 = true := by kernel_check_true
private theorem target68802 : target (flat 68802) = 24153 := of_decide_eq_true (by kernel_check_true)

private theorem move68803 : moveTest 68803 = true := by kernel_check_true
private theorem target68803 : target (flat 68803) = 24169 := of_decide_eq_true (by kernel_check_true)

private theorem move68804 : moveTest 68804 = true := by kernel_check_true
private theorem target68804 : target (flat 68804) = 24175 := of_decide_eq_true (by kernel_check_true)

private theorem move68805 : moveTest 68805 = true := by kernel_check_true
private theorem target68805 : target (flat 68805) = 24183 := of_decide_eq_true (by kernel_check_true)

private theorem move68806 : moveTest 68806 = true := by kernel_check_true
private theorem target68806 : target (flat 68806) = 24190 := of_decide_eq_true (by kernel_check_true)

private theorem move68807 : moveTest 68807 = true := by kernel_check_true
private theorem target68807 : target (flat 68807) = 24132 := of_decide_eq_true (by kernel_check_true)

private theorem move68808 : moveTest 68808 = true := by kernel_check_true
private theorem target68808 : target (flat 68808) = 24149 := of_decide_eq_true (by kernel_check_true)

private theorem move68809 : moveTest 68809 = true := by kernel_check_true
private theorem target68809 : target (flat 68809) = 24147 := of_decide_eq_true (by kernel_check_true)

private theorem move68810 : moveTest 68810 = true := by kernel_check_true
private theorem target68810 : target (flat 68810) = 24159 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 68795 ≤ a) (hi : a < 68811) :
    CheckedAddress a := by
  have choice : a = 68795 ∨ a = 68796 ∨ a = 68797 ∨ a = 68798 ∨ a = 68799 ∨ a = 68800 ∨ a = 68801 ∨ a = 68802 ∨ a = 68803 ∨ a = 68804 ∨ a = 68805 ∨ a = 68806 ∨ a = 68807 ∨ a = 68808 ∨ a = 68809 ∨ a = 68810 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68795]
    exact ⟨move68795, price24167⟩
  · unfold CheckedAddress
    rw [target68796]
    exact ⟨move68796, price24126⟩
  · unfold CheckedAddress
    rw [target68797]
    exact ⟨move68797, price24120⟩
  · unfold CheckedAddress
    rw [target68798]
    exact ⟨move68798, price24178⟩
  · unfold CheckedAddress
    rw [target68799]
    exact ⟨move68799, price24168⟩
  · unfold CheckedAddress
    rw [target68800]
    exact ⟨move68800, price24137⟩
  · unfold CheckedAddress
    rw [target68801]
    exact ⟨move68801, price24155⟩
  · unfold CheckedAddress
    rw [target68802]
    exact ⟨move68802, price24153⟩
  · unfold CheckedAddress
    rw [target68803]
    exact ⟨move68803, price24169⟩
  · unfold CheckedAddress
    rw [target68804]
    exact ⟨move68804, price24175⟩
  · unfold CheckedAddress
    rw [target68805]
    exact ⟨move68805, price24183⟩
  · unfold CheckedAddress
    rw [target68806]
    exact ⟨move68806, price24190⟩
  · unfold CheckedAddress
    rw [target68807]
    exact ⟨move68807, price24132⟩
  · unfold CheckedAddress
    rw [target68808]
    exact ⟨move68808, price24149⟩
  · unfold CheckedAddress
    rw [target68809]
    exact ⟨move68809, price24147⟩
  · unfold CheckedAddress
    rw [target68810]
    exact ⟨move68810, price24159⟩

end Levine.RankThreeLowCharts.Chart429
