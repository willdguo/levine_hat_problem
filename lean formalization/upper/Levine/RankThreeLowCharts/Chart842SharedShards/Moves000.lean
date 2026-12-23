import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98917 : moveTest 98917 = true := by kernel_check_true
private theorem target98917 : target (flat 98917) = 42218 := of_decide_eq_true (by kernel_check_true)

private theorem move98918 : moveTest 98918 = true := by kernel_check_true
private theorem target98918 : target (flat 98918) = 42239 := of_decide_eq_true (by kernel_check_true)

private theorem move98919 : moveTest 98919 = true := by kernel_check_true
private theorem target98919 : target (flat 98919) = 42244 := of_decide_eq_true (by kernel_check_true)

private theorem move98920 : moveTest 98920 = true := by kernel_check_true
private theorem target98920 : target (flat 98920) = 42220 := of_decide_eq_true (by kernel_check_true)

private theorem move98921 : moveTest 98921 = true := by kernel_check_true
private theorem target98921 : target (flat 98921) = 42245 := of_decide_eq_true (by kernel_check_true)

private theorem move98922 : moveTest 98922 = true := by kernel_check_true
private theorem target98922 : target (flat 98922) = 42226 := of_decide_eq_true (by kernel_check_true)

private theorem move98923 : moveTest 98923 = true := by kernel_check_true
private theorem target98923 : target (flat 98923) = 42228 := of_decide_eq_true (by kernel_check_true)

private theorem move98924 : moveTest 98924 = true := by kernel_check_true
private theorem target98924 : target (flat 98924) = 42214 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 98917 ≤ a) (hi : a < 98925) :
    CheckedAddress a := by
  have choice : a = 98917 ∨ a = 98918 ∨ a = 98919 ∨ a = 98920 ∨ a = 98921 ∨ a = 98922 ∨ a = 98923 ∨ a = 98924 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98917]
    exact ⟨move98917, price42218⟩
  · unfold CheckedAddress
    rw [target98918]
    exact ⟨move98918, price42239⟩
  · unfold CheckedAddress
    rw [target98919]
    exact ⟨move98919, price42244⟩
  · unfold CheckedAddress
    rw [target98920]
    exact ⟨move98920, price42220⟩
  · unfold CheckedAddress
    rw [target98921]
    exact ⟨move98921, price42245⟩
  · unfold CheckedAddress
    rw [target98922]
    exact ⟨move98922, price42226⟩
  · unfold CheckedAddress
    rw [target98923]
    exact ⟨move98923, price42228⟩
  · unfold CheckedAddress
    rw [target98924]
    exact ⟨move98924, price42214⟩

end Levine.RankThreeLowCharts.Chart842
