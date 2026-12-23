import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88937 : moveTest 88937 = true := by kernel_check_true
private theorem target88937 : target (flat 88937) = 36280 := of_decide_eq_true (by kernel_check_true)

private theorem move88938 : moveTest 88938 = true := by kernel_check_true
private theorem target88938 : target (flat 88938) = 36248 := of_decide_eq_true (by kernel_check_true)

private theorem move88939 : moveTest 88939 = true := by kernel_check_true
private theorem target88939 : target (flat 88939) = 36282 := of_decide_eq_true (by kernel_check_true)

private theorem move88940 : moveTest 88940 = true := by kernel_check_true
private theorem target88940 : target (flat 88940) = 36274 := of_decide_eq_true (by kernel_check_true)

private theorem move88941 : moveTest 88941 = true := by kernel_check_true
private theorem target88941 : target (flat 88941) = 36277 := of_decide_eq_true (by kernel_check_true)

private theorem move88942 : moveTest 88942 = true := by kernel_check_true
private theorem target88942 : target (flat 88942) = 36243 := of_decide_eq_true (by kernel_check_true)

private theorem move88943 : moveTest 88943 = true := by kernel_check_true
private theorem target88943 : target (flat 88943) = 36266 := of_decide_eq_true (by kernel_check_true)

private theorem move88944 : moveTest 88944 = true := by kernel_check_true
private theorem target88944 : target (flat 88944) = 36269 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 88937 ≤ a) (hi : a < 88945) :
    CheckedAddress a := by
  have choice : a = 88937 ∨ a = 88938 ∨ a = 88939 ∨ a = 88940 ∨ a = 88941 ∨ a = 88942 ∨ a = 88943 ∨ a = 88944 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88937]
    exact ⟨move88937, price36280⟩
  · unfold CheckedAddress
    rw [target88938]
    exact ⟨move88938, price36248⟩
  · unfold CheckedAddress
    rw [target88939]
    exact ⟨move88939, price36282⟩
  · unfold CheckedAddress
    rw [target88940]
    exact ⟨move88940, price36274⟩
  · unfold CheckedAddress
    rw [target88941]
    exact ⟨move88941, price36277⟩
  · unfold CheckedAddress
    rw [target88942]
    exact ⟨move88942, price36243⟩
  · unfold CheckedAddress
    rw [target88943]
    exact ⟨move88943, price36266⟩
  · unfold CheckedAddress
    rw [target88944]
    exact ⟨move88944, price36269⟩

end Levine.RankThreeLowCharts.Chart642
