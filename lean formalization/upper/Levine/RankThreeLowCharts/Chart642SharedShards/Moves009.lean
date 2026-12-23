import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88921 : moveTest 88921 = true := by kernel_check_true
private theorem target88921 : target (flat 88921) = 36264 := of_decide_eq_true (by kernel_check_true)

private theorem move88922 : moveTest 88922 = true := by kernel_check_true
private theorem target88922 : target (flat 88922) = 36273 := of_decide_eq_true (by kernel_check_true)

private theorem move88923 : moveTest 88923 = true := by kernel_check_true
private theorem target88923 : target (flat 88923) = 36282 := of_decide_eq_true (by kernel_check_true)

private theorem move88924 : moveTest 88924 = true := by kernel_check_true
private theorem target88924 : target (flat 88924) = 36250 := of_decide_eq_true (by kernel_check_true)

private theorem move88925 : moveTest 88925 = true := by kernel_check_true
private theorem target88925 : target (flat 88925) = 36278 := of_decide_eq_true (by kernel_check_true)

private theorem move88926 : moveTest 88926 = true := by kernel_check_true
private theorem target88926 : target (flat 88926) = 36280 := of_decide_eq_true (by kernel_check_true)

private theorem move88927 : moveTest 88927 = true := by kernel_check_true
private theorem target88927 : target (flat 88927) = 36234 := of_decide_eq_true (by kernel_check_true)

private theorem move88928 : moveTest 88928 = true := by kernel_check_true
private theorem target88928 : target (flat 88928) = 36233 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 88921 ≤ a) (hi : a < 88929) :
    CheckedAddress a := by
  have choice : a = 88921 ∨ a = 88922 ∨ a = 88923 ∨ a = 88924 ∨ a = 88925 ∨ a = 88926 ∨ a = 88927 ∨ a = 88928 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88921]
    exact ⟨move88921, price36264⟩
  · unfold CheckedAddress
    rw [target88922]
    exact ⟨move88922, price36273⟩
  · unfold CheckedAddress
    rw [target88923]
    exact ⟨move88923, price36282⟩
  · unfold CheckedAddress
    rw [target88924]
    exact ⟨move88924, price36250⟩
  · unfold CheckedAddress
    rw [target88925]
    exact ⟨move88925, price36278⟩
  · unfold CheckedAddress
    rw [target88926]
    exact ⟨move88926, price36280⟩
  · unfold CheckedAddress
    rw [target88927]
    exact ⟨move88927, price36234⟩
  · unfold CheckedAddress
    rw [target88928]
    exact ⟨move88928, price36233⟩

end Levine.RankThreeLowCharts.Chart642
