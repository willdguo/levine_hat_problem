import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34122 : moveTest 34122 = true := by kernel_check_true
private theorem target34122 : target (flat 34122) = 10847 := of_decide_eq_true (by kernel_check_true)

private theorem move34123 : moveTest 34123 = true := by kernel_check_true
private theorem target34123 : target (flat 34123) = 10853 := of_decide_eq_true (by kernel_check_true)

private theorem move34124 : moveTest 34124 = true := by kernel_check_true
private theorem target34124 : target (flat 34124) = 10853 := of_decide_eq_true (by kernel_check_true)

private theorem move34125 : moveTest 34125 = true := by kernel_check_true
private theorem target34125 : target (flat 34125) = 10872 := of_decide_eq_true (by kernel_check_true)

private theorem move34126 : moveTest 34126 = true := by kernel_check_true
private theorem target34126 : target (flat 34126) = 10868 := of_decide_eq_true (by kernel_check_true)

private theorem move34127 : moveTest 34127 = true := by kernel_check_true
private theorem target34127 : target (flat 34127) = 10898 := of_decide_eq_true (by kernel_check_true)

private theorem move34128 : moveTest 34128 = true := by kernel_check_true
private theorem target34128 : target (flat 34128) = 10898 := of_decide_eq_true (by kernel_check_true)

private theorem move34129 : moveTest 34129 = true := by kernel_check_true
private theorem target34129 : target (flat 34129) = 10865 := of_decide_eq_true (by kernel_check_true)

private theorem move34130 : moveTest 34130 = true := by kernel_check_true
private theorem target34130 : target (flat 34130) = 10894 := of_decide_eq_true (by kernel_check_true)

private theorem move34131 : moveTest 34131 = true := by kernel_check_true
private theorem target34131 : target (flat 34131) = 10865 := of_decide_eq_true (by kernel_check_true)

private theorem move34132 : moveTest 34132 = true := by kernel_check_true
private theorem target34132 : target (flat 34132) = 10894 := of_decide_eq_true (by kernel_check_true)

private theorem move34133 : moveTest 34133 = true := by kernel_check_true
private theorem target34133 : target (flat 34133) = 10893 := of_decide_eq_true (by kernel_check_true)

private theorem move34134 : moveTest 34134 = true := by kernel_check_true
private theorem target34134 : target (flat 34134) = 10893 := of_decide_eq_true (by kernel_check_true)

private theorem move34135 : moveTest 34135 = true := by kernel_check_true
private theorem target34135 : target (flat 34135) = 10933 := of_decide_eq_true (by kernel_check_true)

private theorem move34136 : moveTest 34136 = true := by kernel_check_true
private theorem target34136 : target (flat 34136) = 10933 := of_decide_eq_true (by kernel_check_true)

private theorem move34137 : moveTest 34137 = true := by kernel_check_true
private theorem target34137 : target (flat 34137) = 10922 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 34122 ≤ a) (hi : a < 34138) :
    CheckedAddress a := by
  have choice : a = 34122 ∨ a = 34123 ∨ a = 34124 ∨ a = 34125 ∨ a = 34126 ∨ a = 34127 ∨ a = 34128 ∨ a = 34129 ∨ a = 34130 ∨ a = 34131 ∨ a = 34132 ∨ a = 34133 ∨ a = 34134 ∨ a = 34135 ∨ a = 34136 ∨ a = 34137 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34122]
    exact ⟨move34122, price10847⟩
  · unfold CheckedAddress
    rw [target34123]
    exact ⟨move34123, price10853⟩
  · unfold CheckedAddress
    rw [target34124]
    exact ⟨move34124, price10853⟩
  · unfold CheckedAddress
    rw [target34125]
    exact ⟨move34125, price10872⟩
  · unfold CheckedAddress
    rw [target34126]
    exact ⟨move34126, price10868⟩
  · unfold CheckedAddress
    rw [target34127]
    exact ⟨move34127, price10898⟩
  · unfold CheckedAddress
    rw [target34128]
    exact ⟨move34128, price10898⟩
  · unfold CheckedAddress
    rw [target34129]
    exact ⟨move34129, price10865⟩
  · unfold CheckedAddress
    rw [target34130]
    exact ⟨move34130, price10894⟩
  · unfold CheckedAddress
    rw [target34131]
    exact ⟨move34131, price10865⟩
  · unfold CheckedAddress
    rw [target34132]
    exact ⟨move34132, price10894⟩
  · unfold CheckedAddress
    rw [target34133]
    exact ⟨move34133, price10893⟩
  · unfold CheckedAddress
    rw [target34134]
    exact ⟨move34134, price10893⟩
  · unfold CheckedAddress
    rw [target34135]
    exact ⟨move34135, price10933⟩
  · unfold CheckedAddress
    rw [target34136]
    exact ⟨move34136, price10933⟩
  · unfold CheckedAddress
    rw [target34137]
    exact ⟨move34137, price10922⟩

end Levine.RankThreeLowCharts.Chart103
