import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18939 : moveTest 18939 = true := by kernel_check_true
private theorem target18939 : target (flat 18939) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move18940 : moveTest 18940 = true := by kernel_check_true
private theorem target18940 : target (flat 18940) = 3249 := of_decide_eq_true (by kernel_check_true)

private theorem move18941 : moveTest 18941 = true := by kernel_check_true
private theorem target18941 : target (flat 18941) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move18942 : moveTest 18942 = true := by kernel_check_true
private theorem target18942 : target (flat 18942) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move18943 : moveTest 18943 = true := by kernel_check_true
private theorem target18943 : target (flat 18943) = 3253 := of_decide_eq_true (by kernel_check_true)

private theorem move18944 : moveTest 18944 = true := by kernel_check_true
private theorem target18944 : target (flat 18944) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18945 : moveTest 18945 = true := by kernel_check_true
private theorem target18945 : target (flat 18945) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move18946 : moveTest 18946 = true := by kernel_check_true
private theorem target18946 : target (flat 18946) = 3258 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 18939 ≤ a) (hi : a < 18947) :
    CheckedAddress a := by
  have choice : a = 18939 ∨ a = 18940 ∨ a = 18941 ∨ a = 18942 ∨ a = 18943 ∨ a = 18944 ∨ a = 18945 ∨ a = 18946 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18939]
    exact ⟨move18939, price3250⟩
  · unfold CheckedAddress
    rw [target18940]
    exact ⟨move18940, price3249⟩
  · unfold CheckedAddress
    rw [target18941]
    exact ⟨move18941, price3250⟩
  · unfold CheckedAddress
    rw [target18942]
    exact ⟨move18942, price3250⟩
  · unfold CheckedAddress
    rw [target18943]
    exact ⟨move18943, price3253⟩
  · unfold CheckedAddress
    rw [target18944]
    exact ⟨move18944, price3256⟩
  · unfold CheckedAddress
    rw [target18945]
    exact ⟨move18945, price3251⟩
  · unfold CheckedAddress
    rw [target18946]
    exact ⟨move18946, price3258⟩

end Levine.RankThreeLowCharts.Chart41
