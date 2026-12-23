import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114899 : moveTest 114899 = true := by kernel_check_true
private theorem target114899 : target (flat 114899) = 50179 := of_decide_eq_true (by kernel_check_true)

private theorem move114900 : moveTest 114900 = true := by kernel_check_true
private theorem target114900 : target (flat 114900) = 50195 := of_decide_eq_true (by kernel_check_true)

private theorem move114901 : moveTest 114901 = true := by kernel_check_true
private theorem target114901 : target (flat 114901) = 50196 := of_decide_eq_true (by kernel_check_true)

private theorem move114902 : moveTest 114902 = true := by kernel_check_true
private theorem target114902 : target (flat 114902) = 50196 := of_decide_eq_true (by kernel_check_true)

private theorem move114903 : moveTest 114903 = true := by kernel_check_true
private theorem target114903 : target (flat 114903) = 50160 := of_decide_eq_true (by kernel_check_true)

private theorem move114904 : moveTest 114904 = true := by kernel_check_true
private theorem target114904 : target (flat 114904) = 50164 := of_decide_eq_true (by kernel_check_true)

private theorem move114905 : moveTest 114905 = true := by kernel_check_true
private theorem target114905 : target (flat 114905) = 50150 := of_decide_eq_true (by kernel_check_true)

private theorem move114906 : moveTest 114906 = true := by kernel_check_true
private theorem target114906 : target (flat 114906) = 50155 := of_decide_eq_true (by kernel_check_true)

private theorem move114907 : moveTest 114907 = true := by kernel_check_true
private theorem target114907 : target (flat 114907) = 50183 := of_decide_eq_true (by kernel_check_true)

private theorem move114908 : moveTest 114908 = true := by kernel_check_true
private theorem target114908 : target (flat 114908) = 50181 := of_decide_eq_true (by kernel_check_true)

private theorem move114909 : moveTest 114909 = true := by kernel_check_true
private theorem target114909 : target (flat 114909) = 50146 := of_decide_eq_true (by kernel_check_true)

private theorem move114910 : moveTest 114910 = true := by kernel_check_true
private theorem target114910 : target (flat 114910) = 50136 := of_decide_eq_true (by kernel_check_true)

private theorem move114911 : moveTest 114911 = true := by kernel_check_true
private theorem target114911 : target (flat 114911) = 50176 := of_decide_eq_true (by kernel_check_true)

private theorem move114912 : moveTest 114912 = true := by kernel_check_true
private theorem target114912 : target (flat 114912) = 50145 := of_decide_eq_true (by kernel_check_true)

private theorem move114913 : moveTest 114913 = true := by kernel_check_true
private theorem target114913 : target (flat 114913) = 50137 := of_decide_eq_true (by kernel_check_true)

private theorem move114914 : moveTest 114914 = true := by kernel_check_true
private theorem target114914 : target (flat 114914) = 50177 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 114899 ≤ a) (hi : a < 114915) :
    CheckedAddress a := by
  have choice : a = 114899 ∨ a = 114900 ∨ a = 114901 ∨ a = 114902 ∨ a = 114903 ∨ a = 114904 ∨ a = 114905 ∨ a = 114906 ∨ a = 114907 ∨ a = 114908 ∨ a = 114909 ∨ a = 114910 ∨ a = 114911 ∨ a = 114912 ∨ a = 114913 ∨ a = 114914 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114899]
    exact ⟨move114899, price50179⟩
  · unfold CheckedAddress
    rw [target114900]
    exact ⟨move114900, price50195⟩
  · unfold CheckedAddress
    rw [target114901]
    exact ⟨move114901, price50196⟩
  · unfold CheckedAddress
    rw [target114902]
    exact ⟨move114902, price50196⟩
  · unfold CheckedAddress
    rw [target114903]
    exact ⟨move114903, price50160⟩
  · unfold CheckedAddress
    rw [target114904]
    exact ⟨move114904, price50164⟩
  · unfold CheckedAddress
    rw [target114905]
    exact ⟨move114905, price50150⟩
  · unfold CheckedAddress
    rw [target114906]
    exact ⟨move114906, price50155⟩
  · unfold CheckedAddress
    rw [target114907]
    exact ⟨move114907, price50183⟩
  · unfold CheckedAddress
    rw [target114908]
    exact ⟨move114908, price50181⟩
  · unfold CheckedAddress
    rw [target114909]
    exact ⟨move114909, price50146⟩
  · unfold CheckedAddress
    rw [target114910]
    exact ⟨move114910, price50136⟩
  · unfold CheckedAddress
    rw [target114911]
    exact ⟨move114911, price50176⟩
  · unfold CheckedAddress
    rw [target114912]
    exact ⟨move114912, price50145⟩
  · unfold CheckedAddress
    rw [target114913]
    exact ⟨move114913, price50137⟩
  · unfold CheckedAddress
    rw [target114914]
    exact ⟨move114914, price50177⟩

end Levine.RankThreeLowCharts.Chart1472
