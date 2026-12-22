import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107283 : moveTest 107283 = true := by kernel_check_true
private theorem target107283 : target (flat 107283) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107284 : moveTest 107284 = true := by kernel_check_true
private theorem target107284 : target (flat 107284) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107285 : moveTest 107285 = true := by kernel_check_true
private theorem target107285 : target (flat 107285) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107286 : moveTest 107286 = true := by kernel_check_true
private theorem target107286 : target (flat 107286) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107287 : moveTest 107287 = true := by kernel_check_true
private theorem target107287 : target (flat 107287) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107288 : moveTest 107288 = true := by kernel_check_true
private theorem target107288 : target (flat 107288) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107289 : moveTest 107289 = true := by kernel_check_true
private theorem target107289 : target (flat 107289) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107290 : moveTest 107290 = true := by kernel_check_true
private theorem target107290 : target (flat 107290) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 107283 ≤ a) (hi : a < 107291) :
    CheckedAddress a := by
  have choice : a = 107283 ∨ a = 107284 ∨ a = 107285 ∨ a = 107286 ∨ a = 107287 ∨ a = 107288 ∨ a = 107289 ∨ a = 107290 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107283]
    exact ⟨move107283, price45382⟩
  · unfold CheckedAddress
    rw [target107284]
    exact ⟨move107284, price45386⟩
  · unfold CheckedAddress
    rw [target107285]
    exact ⟨move107285, price45383⟩
  · unfold CheckedAddress
    rw [target107286]
    exact ⟨move107286, price45385⟩
  · unfold CheckedAddress
    rw [target107287]
    exact ⟨move107287, price45382⟩
  · unfold CheckedAddress
    rw [target107288]
    exact ⟨move107288, price45386⟩
  · unfold CheckedAddress
    rw [target107289]
    exact ⟨move107289, price45383⟩
  · unfold CheckedAddress
    rw [target107290]
    exact ⟨move107290, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
