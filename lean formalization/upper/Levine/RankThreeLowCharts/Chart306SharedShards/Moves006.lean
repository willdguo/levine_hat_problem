import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59794 : moveTest 59794 = true := by kernel_check_true
private theorem target59794 : target (flat 59794) = 19833 := of_decide_eq_true (by kernel_check_true)

private theorem move59795 : moveTest 59795 = true := by kernel_check_true
private theorem target59795 : target (flat 59795) = 19826 := of_decide_eq_true (by kernel_check_true)

private theorem move59796 : moveTest 59796 = true := by kernel_check_true
private theorem target59796 : target (flat 59796) = 19826 := of_decide_eq_true (by kernel_check_true)

private theorem move59797 : moveTest 59797 = true := by kernel_check_true
private theorem target59797 : target (flat 59797) = 19900 := of_decide_eq_true (by kernel_check_true)

private theorem move59798 : moveTest 59798 = true := by kernel_check_true
private theorem target59798 : target (flat 59798) = 19873 := of_decide_eq_true (by kernel_check_true)

private theorem move59799 : moveTest 59799 = true := by kernel_check_true
private theorem target59799 : target (flat 59799) = 19837 := of_decide_eq_true (by kernel_check_true)

private theorem move59800 : moveTest 59800 = true := by kernel_check_true
private theorem target59800 : target (flat 59800) = 19886 := of_decide_eq_true (by kernel_check_true)

private theorem move59801 : moveTest 59801 = true := by kernel_check_true
private theorem target59801 : target (flat 59801) = 19859 := of_decide_eq_true (by kernel_check_true)

private theorem move59802 : moveTest 59802 = true := by kernel_check_true
private theorem target59802 : target (flat 59802) = 19837 := of_decide_eq_true (by kernel_check_true)

private theorem move59803 : moveTest 59803 = true := by kernel_check_true
private theorem target59803 : target (flat 59803) = 19886 := of_decide_eq_true (by kernel_check_true)

private theorem move59804 : moveTest 59804 = true := by kernel_check_true
private theorem target59804 : target (flat 59804) = 19859 := of_decide_eq_true (by kernel_check_true)

private theorem move59805 : moveTest 59805 = true := by kernel_check_true
private theorem target59805 : target (flat 59805) = 19899 := of_decide_eq_true (by kernel_check_true)

private theorem move59806 : moveTest 59806 = true := by kernel_check_true
private theorem target59806 : target (flat 59806) = 19872 := of_decide_eq_true (by kernel_check_true)

private theorem move59807 : moveTest 59807 = true := by kernel_check_true
private theorem target59807 : target (flat 59807) = 19841 := of_decide_eq_true (by kernel_check_true)

private theorem move59808 : moveTest 59808 = true := by kernel_check_true
private theorem target59808 : target (flat 59808) = 19890 := of_decide_eq_true (by kernel_check_true)

private theorem move59809 : moveTest 59809 = true := by kernel_check_true
private theorem target59809 : target (flat 59809) = 19863 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 59794 ≤ a) (hi : a < 59810) :
    CheckedAddress a := by
  have choice : a = 59794 ∨ a = 59795 ∨ a = 59796 ∨ a = 59797 ∨ a = 59798 ∨ a = 59799 ∨ a = 59800 ∨ a = 59801 ∨ a = 59802 ∨ a = 59803 ∨ a = 59804 ∨ a = 59805 ∨ a = 59806 ∨ a = 59807 ∨ a = 59808 ∨ a = 59809 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59794]
    exact ⟨move59794, price19833⟩
  · unfold CheckedAddress
    rw [target59795]
    exact ⟨move59795, price19826⟩
  · unfold CheckedAddress
    rw [target59796]
    exact ⟨move59796, price19826⟩
  · unfold CheckedAddress
    rw [target59797]
    exact ⟨move59797, price19900⟩
  · unfold CheckedAddress
    rw [target59798]
    exact ⟨move59798, price19873⟩
  · unfold CheckedAddress
    rw [target59799]
    exact ⟨move59799, price19837⟩
  · unfold CheckedAddress
    rw [target59800]
    exact ⟨move59800, price19886⟩
  · unfold CheckedAddress
    rw [target59801]
    exact ⟨move59801, price19859⟩
  · unfold CheckedAddress
    rw [target59802]
    exact ⟨move59802, price19837⟩
  · unfold CheckedAddress
    rw [target59803]
    exact ⟨move59803, price19886⟩
  · unfold CheckedAddress
    rw [target59804]
    exact ⟨move59804, price19859⟩
  · unfold CheckedAddress
    rw [target59805]
    exact ⟨move59805, price19899⟩
  · unfold CheckedAddress
    rw [target59806]
    exact ⟨move59806, price19872⟩
  · unfold CheckedAddress
    rw [target59807]
    exact ⟨move59807, price19841⟩
  · unfold CheckedAddress
    rw [target59808]
    exact ⟨move59808, price19890⟩
  · unfold CheckedAddress
    rw [target59809]
    exact ⟨move59809, price19863⟩

end Levine.RankThreeLowCharts.Chart306
