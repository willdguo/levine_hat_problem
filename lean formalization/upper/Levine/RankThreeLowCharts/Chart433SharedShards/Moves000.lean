import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68942 : moveTest 68942 = true := by kernel_check_true
private theorem target68942 : target (flat 68942) = 24313 := of_decide_eq_true (by kernel_check_true)

private theorem move68943 : moveTest 68943 = true := by kernel_check_true
private theorem target68943 : target (flat 68943) = 24316 := of_decide_eq_true (by kernel_check_true)

private theorem move68944 : moveTest 68944 = true := by kernel_check_true
private theorem target68944 : target (flat 68944) = 24314 := of_decide_eq_true (by kernel_check_true)

private theorem move68945 : moveTest 68945 = true := by kernel_check_true
private theorem target68945 : target (flat 68945) = 24312 := of_decide_eq_true (by kernel_check_true)

private theorem move68946 : moveTest 68946 = true := by kernel_check_true
private theorem target68946 : target (flat 68946) = 24315 := of_decide_eq_true (by kernel_check_true)

private theorem move68947 : moveTest 68947 = true := by kernel_check_true
private theorem target68947 : target (flat 68947) = 24311 := of_decide_eq_true (by kernel_check_true)

private theorem move68948 : moveTest 68948 = true := by kernel_check_true
private theorem target68948 : target (flat 68948) = 24319 := of_decide_eq_true (by kernel_check_true)

private theorem move68949 : moveTest 68949 = true := by kernel_check_true
private theorem target68949 : target (flat 68949) = 24334 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 68942 ≤ a) (hi : a < 68950) :
    CheckedAddress a := by
  have choice : a = 68942 ∨ a = 68943 ∨ a = 68944 ∨ a = 68945 ∨ a = 68946 ∨ a = 68947 ∨ a = 68948 ∨ a = 68949 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68942]
    exact ⟨move68942, price24313⟩
  · unfold CheckedAddress
    rw [target68943]
    exact ⟨move68943, price24316⟩
  · unfold CheckedAddress
    rw [target68944]
    exact ⟨move68944, price24314⟩
  · unfold CheckedAddress
    rw [target68945]
    exact ⟨move68945, price24312⟩
  · unfold CheckedAddress
    rw [target68946]
    exact ⟨move68946, price24315⟩
  · unfold CheckedAddress
    rw [target68947]
    exact ⟨move68947, price24311⟩
  · unfold CheckedAddress
    rw [target68948]
    exact ⟨move68948, price24319⟩
  · unfold CheckedAddress
    rw [target68949]
    exact ⟨move68949, price24334⟩

end Levine.RankThreeLowCharts.Chart433
