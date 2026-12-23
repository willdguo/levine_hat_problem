import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49941 : moveTest 49941 = true := by kernel_check_true
private theorem target49941 : target (flat 49941) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49942 : moveTest 49942 = true := by kernel_check_true
private theorem target49942 : target (flat 49942) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49943 : moveTest 49943 = true := by kernel_check_true
private theorem target49943 : target (flat 49943) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49944 : moveTest 49944 = true := by kernel_check_true
private theorem target49944 : target (flat 49944) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49945 : moveTest 49945 = true := by kernel_check_true
private theorem target49945 : target (flat 49945) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49946 : moveTest 49946 = true := by kernel_check_true
private theorem target49946 : target (flat 49946) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49947 : moveTest 49947 = true := by kernel_check_true
private theorem target49947 : target (flat 49947) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move49948 : moveTest 49948 = true := by kernel_check_true
private theorem target49948 : target (flat 49948) = 17099 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 49941 ≤ a) (hi : a < 49949) :
    CheckedAddress a := by
  have choice : a = 49941 ∨ a = 49942 ∨ a = 49943 ∨ a = 49944 ∨ a = 49945 ∨ a = 49946 ∨ a = 49947 ∨ a = 49948 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49941]
    exact ⟨move49941, price17098⟩
  · unfold CheckedAddress
    rw [target49942]
    exact ⟨move49942, price17099⟩
  · unfold CheckedAddress
    rw [target49943]
    exact ⟨move49943, price17102⟩
  · unfold CheckedAddress
    rw [target49944]
    exact ⟨move49944, price17100⟩
  · unfold CheckedAddress
    rw [target49945]
    exact ⟨move49945, price17101⟩
  · unfold CheckedAddress
    rw [target49946]
    exact ⟨move49946, price17092⟩
  · unfold CheckedAddress
    rw [target49947]
    exact ⟨move49947, price17103⟩
  · unfold CheckedAddress
    rw [target49948]
    exact ⟨move49948, price17099⟩

end Levine.RankThreeLowCharts.Chart242
