import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98941 : moveTest 98941 = true := by kernel_check_true
private theorem target98941 : target (flat 98941) = 42220 := of_decide_eq_true (by kernel_check_true)

private theorem move98942 : moveTest 98942 = true := by kernel_check_true
private theorem target98942 : target (flat 98942) = 42213 := of_decide_eq_true (by kernel_check_true)

private theorem move98943 : moveTest 98943 = true := by kernel_check_true
private theorem target98943 : target (flat 98943) = 42245 := of_decide_eq_true (by kernel_check_true)

private theorem move98944 : moveTest 98944 = true := by kernel_check_true
private theorem target98944 : target (flat 98944) = 42233 := of_decide_eq_true (by kernel_check_true)

private theorem move98945 : moveTest 98945 = true := by kernel_check_true
private theorem target98945 : target (flat 98945) = 42225 := of_decide_eq_true (by kernel_check_true)

private theorem move98946 : moveTest 98946 = true := by kernel_check_true
private theorem target98946 : target (flat 98946) = 42237 := of_decide_eq_true (by kernel_check_true)

private theorem move98947 : moveTest 98947 = true := by kernel_check_true
private theorem target98947 : target (flat 98947) = 42240 := of_decide_eq_true (by kernel_check_true)

private theorem move98948 : moveTest 98948 = true := by kernel_check_true
private theorem target98948 : target (flat 98948) = 42217 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 98941 ≤ a) (hi : a < 98949) :
    CheckedAddress a := by
  have choice : a = 98941 ∨ a = 98942 ∨ a = 98943 ∨ a = 98944 ∨ a = 98945 ∨ a = 98946 ∨ a = 98947 ∨ a = 98948 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98941]
    exact ⟨move98941, price42220⟩
  · unfold CheckedAddress
    rw [target98942]
    exact ⟨move98942, price42213⟩
  · unfold CheckedAddress
    rw [target98943]
    exact ⟨move98943, price42245⟩
  · unfold CheckedAddress
    rw [target98944]
    exact ⟨move98944, price42233⟩
  · unfold CheckedAddress
    rw [target98945]
    exact ⟨move98945, price42225⟩
  · unfold CheckedAddress
    rw [target98946]
    exact ⟨move98946, price42237⟩
  · unfold CheckedAddress
    rw [target98947]
    exact ⟨move98947, price42240⟩
  · unfold CheckedAddress
    rw [target98948]
    exact ⟨move98948, price42217⟩

end Levine.RankThreeLowCharts.Chart842
