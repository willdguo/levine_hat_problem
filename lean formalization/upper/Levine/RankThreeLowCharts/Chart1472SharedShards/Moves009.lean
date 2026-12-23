import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114883 : moveTest 114883 = true := by kernel_check_true
private theorem target114883 : target (flat 114883) = 50194 := of_decide_eq_true (by kernel_check_true)

private theorem move114884 : moveTest 114884 = true := by kernel_check_true
private theorem target114884 : target (flat 114884) = 50158 := of_decide_eq_true (by kernel_check_true)

private theorem move114885 : moveTest 114885 = true := by kernel_check_true
private theorem target114885 : target (flat 114885) = 50148 := of_decide_eq_true (by kernel_check_true)

private theorem move114886 : moveTest 114886 = true := by kernel_check_true
private theorem target114886 : target (flat 114886) = 50162 := of_decide_eq_true (by kernel_check_true)

private theorem move114887 : moveTest 114887 = true := by kernel_check_true
private theorem target114887 : target (flat 114887) = 50153 := of_decide_eq_true (by kernel_check_true)

private theorem move114888 : moveTest 114888 = true := by kernel_check_true
private theorem target114888 : target (flat 114888) = 50160 := of_decide_eq_true (by kernel_check_true)

private theorem move114889 : moveTest 114889 = true := by kernel_check_true
private theorem target114889 : target (flat 114889) = 50150 := of_decide_eq_true (by kernel_check_true)

private theorem move114890 : moveTest 114890 = true := by kernel_check_true
private theorem target114890 : target (flat 114890) = 50164 := of_decide_eq_true (by kernel_check_true)

private theorem move114891 : moveTest 114891 = true := by kernel_check_true
private theorem target114891 : target (flat 114891) = 50155 := of_decide_eq_true (by kernel_check_true)

private theorem move114892 : moveTest 114892 = true := by kernel_check_true
private theorem target114892 : target (flat 114892) = 50143 := of_decide_eq_true (by kernel_check_true)

private theorem move114893 : moveTest 114893 = true := by kernel_check_true
private theorem target114893 : target (flat 114893) = 50142 := of_decide_eq_true (by kernel_check_true)

private theorem move114894 : moveTest 114894 = true := by kernel_check_true
private theorem target114894 : target (flat 114894) = 50142 := of_decide_eq_true (by kernel_check_true)

private theorem move114895 : moveTest 114895 = true := by kernel_check_true
private theorem target114895 : target (flat 114895) = 50143 := of_decide_eq_true (by kernel_check_true)

private theorem move114896 : moveTest 114896 = true := by kernel_check_true
private theorem target114896 : target (flat 114896) = 50141 := of_decide_eq_true (by kernel_check_true)

private theorem move114897 : moveTest 114897 = true := by kernel_check_true
private theorem target114897 : target (flat 114897) = 50141 := of_decide_eq_true (by kernel_check_true)

private theorem move114898 : moveTest 114898 = true := by kernel_check_true
private theorem target114898 : target (flat 114898) = 50195 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 114883 ≤ a) (hi : a < 114899) :
    CheckedAddress a := by
  have choice : a = 114883 ∨ a = 114884 ∨ a = 114885 ∨ a = 114886 ∨ a = 114887 ∨ a = 114888 ∨ a = 114889 ∨ a = 114890 ∨ a = 114891 ∨ a = 114892 ∨ a = 114893 ∨ a = 114894 ∨ a = 114895 ∨ a = 114896 ∨ a = 114897 ∨ a = 114898 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114883]
    exact ⟨move114883, price50194⟩
  · unfold CheckedAddress
    rw [target114884]
    exact ⟨move114884, price50158⟩
  · unfold CheckedAddress
    rw [target114885]
    exact ⟨move114885, price50148⟩
  · unfold CheckedAddress
    rw [target114886]
    exact ⟨move114886, price50162⟩
  · unfold CheckedAddress
    rw [target114887]
    exact ⟨move114887, price50153⟩
  · unfold CheckedAddress
    rw [target114888]
    exact ⟨move114888, price50160⟩
  · unfold CheckedAddress
    rw [target114889]
    exact ⟨move114889, price50150⟩
  · unfold CheckedAddress
    rw [target114890]
    exact ⟨move114890, price50164⟩
  · unfold CheckedAddress
    rw [target114891]
    exact ⟨move114891, price50155⟩
  · unfold CheckedAddress
    rw [target114892]
    exact ⟨move114892, price50143⟩
  · unfold CheckedAddress
    rw [target114893]
    exact ⟨move114893, price50142⟩
  · unfold CheckedAddress
    rw [target114894]
    exact ⟨move114894, price50142⟩
  · unfold CheckedAddress
    rw [target114895]
    exact ⟨move114895, price50143⟩
  · unfold CheckedAddress
    rw [target114896]
    exact ⟨move114896, price50141⟩
  · unfold CheckedAddress
    rw [target114897]
    exact ⟨move114897, price50141⟩
  · unfold CheckedAddress
    rw [target114898]
    exact ⟨move114898, price50195⟩

end Levine.RankThreeLowCharts.Chart1472
