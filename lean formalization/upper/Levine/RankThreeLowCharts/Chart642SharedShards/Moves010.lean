import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88929 : moveTest 88929 = true := by kernel_check_true
private theorem target88929 : target (flat 88929) = 36246 := of_decide_eq_true (by kernel_check_true)

private theorem move88930 : moveTest 88930 = true := by kernel_check_true
private theorem target88930 : target (flat 88930) = 36250 := of_decide_eq_true (by kernel_check_true)

private theorem move88931 : moveTest 88931 = true := by kernel_check_true
private theorem target88931 : target (flat 88931) = 36264 := of_decide_eq_true (by kernel_check_true)

private theorem move88932 : moveTest 88932 = true := by kernel_check_true
private theorem target88932 : target (flat 88932) = 36273 := of_decide_eq_true (by kernel_check_true)

private theorem move88933 : moveTest 88933 = true := by kernel_check_true
private theorem target88933 : target (flat 88933) = 36256 := of_decide_eq_true (by kernel_check_true)

private theorem move88934 : moveTest 88934 = true := by kernel_check_true
private theorem target88934 : target (flat 88934) = 36270 := of_decide_eq_true (by kernel_check_true)

private theorem move88935 : moveTest 88935 = true := by kernel_check_true
private theorem target88935 : target (flat 88935) = 36278 := of_decide_eq_true (by kernel_check_true)

private theorem move88936 : moveTest 88936 = true := by kernel_check_true
private theorem target88936 : target (flat 88936) = 36259 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 88929 ≤ a) (hi : a < 88937) :
    CheckedAddress a := by
  have choice : a = 88929 ∨ a = 88930 ∨ a = 88931 ∨ a = 88932 ∨ a = 88933 ∨ a = 88934 ∨ a = 88935 ∨ a = 88936 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88929]
    exact ⟨move88929, price36246⟩
  · unfold CheckedAddress
    rw [target88930]
    exact ⟨move88930, price36250⟩
  · unfold CheckedAddress
    rw [target88931]
    exact ⟨move88931, price36264⟩
  · unfold CheckedAddress
    rw [target88932]
    exact ⟨move88932, price36273⟩
  · unfold CheckedAddress
    rw [target88933]
    exact ⟨move88933, price36256⟩
  · unfold CheckedAddress
    rw [target88934]
    exact ⟨move88934, price36270⟩
  · unfold CheckedAddress
    rw [target88935]
    exact ⟨move88935, price36278⟩
  · unfold CheckedAddress
    rw [target88936]
    exact ⟨move88936, price36259⟩

end Levine.RankThreeLowCharts.Chart642
