import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107459 : moveTest 107459 = true := by kernel_check_true
private theorem target107459 : target (flat 107459) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107460 : moveTest 107460 = true := by kernel_check_true
private theorem target107460 : target (flat 107460) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107461 : moveTest 107461 = true := by kernel_check_true
private theorem target107461 : target (flat 107461) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107462 : moveTest 107462 = true := by kernel_check_true
private theorem target107462 : target (flat 107462) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107463 : moveTest 107463 = true := by kernel_check_true
private theorem target107463 : target (flat 107463) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107464 : moveTest 107464 = true := by kernel_check_true
private theorem target107464 : target (flat 107464) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107465 : moveTest 107465 = true := by kernel_check_true
private theorem target107465 : target (flat 107465) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107466 : moveTest 107466 = true := by kernel_check_true
private theorem target107466 : target (flat 107466) = 45381 := of_decide_eq_true (by kernel_check_true)


theorem moves26 (a : ℕ) (lo : 107459 ≤ a) (hi : a < 107467) :
    CheckedAddress a := by
  have choice : a = 107459 ∨ a = 107460 ∨ a = 107461 ∨ a = 107462 ∨ a = 107463 ∨ a = 107464 ∨ a = 107465 ∨ a = 107466 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107459]
    exact ⟨move107459, price45384⟩
  · unfold CheckedAddress
    rw [target107460]
    exact ⟨move107460, price45380⟩
  · unfold CheckedAddress
    rw [target107461]
    exact ⟨move107461, price45384⟩
  · unfold CheckedAddress
    rw [target107462]
    exact ⟨move107462, price45384⟩
  · unfold CheckedAddress
    rw [target107463]
    exact ⟨move107463, price45380⟩
  · unfold CheckedAddress
    rw [target107464]
    exact ⟨move107464, price45384⟩
  · unfold CheckedAddress
    rw [target107465]
    exact ⟨move107465, price45384⟩
  · unfold CheckedAddress
    rw [target107466]
    exact ⟨move107466, price45381⟩

end Levine.RankThreeLowCharts.Chart1044
