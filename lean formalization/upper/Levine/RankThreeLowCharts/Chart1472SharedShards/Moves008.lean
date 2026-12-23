import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114867 : moveTest 114867 = true := by kernel_check_true
private theorem target114867 : target (flat 114867) = 50189 := of_decide_eq_true (by kernel_check_true)

private theorem move114868 : moveTest 114868 = true := by kernel_check_true
private theorem target114868 : target (flat 114868) = 50193 := of_decide_eq_true (by kernel_check_true)

private theorem move114869 : moveTest 114869 = true := by kernel_check_true
private theorem target114869 : target (flat 114869) = 50181 := of_decide_eq_true (by kernel_check_true)

private theorem move114870 : moveTest 114870 = true := by kernel_check_true
private theorem target114870 : target (flat 114870) = 50183 := of_decide_eq_true (by kernel_check_true)

private theorem move114871 : moveTest 114871 = true := by kernel_check_true
private theorem target114871 : target (flat 114871) = 50158 := of_decide_eq_true (by kernel_check_true)

private theorem move114872 : moveTest 114872 = true := by kernel_check_true
private theorem target114872 : target (flat 114872) = 50162 := of_decide_eq_true (by kernel_check_true)

private theorem move114873 : moveTest 114873 = true := by kernel_check_true
private theorem target114873 : target (flat 114873) = 50148 := of_decide_eq_true (by kernel_check_true)

private theorem move114874 : moveTest 114874 = true := by kernel_check_true
private theorem target114874 : target (flat 114874) = 50153 := of_decide_eq_true (by kernel_check_true)

private theorem move114875 : moveTest 114875 = true := by kernel_check_true
private theorem target114875 : target (flat 114875) = 50139 := of_decide_eq_true (by kernel_check_true)

private theorem move114876 : moveTest 114876 = true := by kernel_check_true
private theorem target114876 : target (flat 114876) = 50140 := of_decide_eq_true (by kernel_check_true)

private theorem move114877 : moveTest 114877 = true := by kernel_check_true
private theorem target114877 : target (flat 114877) = 50140 := of_decide_eq_true (by kernel_check_true)

private theorem move114878 : moveTest 114878 = true := by kernel_check_true
private theorem target114878 : target (flat 114878) = 50139 := of_decide_eq_true (by kernel_check_true)

private theorem move114879 : moveTest 114879 = true := by kernel_check_true
private theorem target114879 : target (flat 114879) = 50138 := of_decide_eq_true (by kernel_check_true)

private theorem move114880 : moveTest 114880 = true := by kernel_check_true
private theorem target114880 : target (flat 114880) = 50138 := of_decide_eq_true (by kernel_check_true)

private theorem move114881 : moveTest 114881 = true := by kernel_check_true
private theorem target114881 : target (flat 114881) = 50178 := of_decide_eq_true (by kernel_check_true)

private theorem move114882 : moveTest 114882 = true := by kernel_check_true
private theorem target114882 : target (flat 114882) = 50194 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 114867 ≤ a) (hi : a < 114883) :
    CheckedAddress a := by
  have choice : a = 114867 ∨ a = 114868 ∨ a = 114869 ∨ a = 114870 ∨ a = 114871 ∨ a = 114872 ∨ a = 114873 ∨ a = 114874 ∨ a = 114875 ∨ a = 114876 ∨ a = 114877 ∨ a = 114878 ∨ a = 114879 ∨ a = 114880 ∨ a = 114881 ∨ a = 114882 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114867]
    exact ⟨move114867, price50189⟩
  · unfold CheckedAddress
    rw [target114868]
    exact ⟨move114868, price50193⟩
  · unfold CheckedAddress
    rw [target114869]
    exact ⟨move114869, price50181⟩
  · unfold CheckedAddress
    rw [target114870]
    exact ⟨move114870, price50183⟩
  · unfold CheckedAddress
    rw [target114871]
    exact ⟨move114871, price50158⟩
  · unfold CheckedAddress
    rw [target114872]
    exact ⟨move114872, price50162⟩
  · unfold CheckedAddress
    rw [target114873]
    exact ⟨move114873, price50148⟩
  · unfold CheckedAddress
    rw [target114874]
    exact ⟨move114874, price50153⟩
  · unfold CheckedAddress
    rw [target114875]
    exact ⟨move114875, price50139⟩
  · unfold CheckedAddress
    rw [target114876]
    exact ⟨move114876, price50140⟩
  · unfold CheckedAddress
    rw [target114877]
    exact ⟨move114877, price50140⟩
  · unfold CheckedAddress
    rw [target114878]
    exact ⟨move114878, price50139⟩
  · unfold CheckedAddress
    rw [target114879]
    exact ⟨move114879, price50138⟩
  · unfold CheckedAddress
    rw [target114880]
    exact ⟨move114880, price50138⟩
  · unfold CheckedAddress
    rw [target114881]
    exact ⟨move114881, price50178⟩
  · unfold CheckedAddress
    rw [target114882]
    exact ⟨move114882, price50194⟩

end Levine.RankThreeLowCharts.Chart1472
