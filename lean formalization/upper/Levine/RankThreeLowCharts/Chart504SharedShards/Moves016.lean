import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79808 : moveTest 79808 = true := by kernel_check_true
private theorem target79808 : target (flat 79808) = 30598 := of_decide_eq_true (by kernel_check_true)

private theorem move79809 : moveTest 79809 = true := by kernel_check_true
private theorem target79809 : target (flat 79809) = 30607 := of_decide_eq_true (by kernel_check_true)

private theorem move79810 : moveTest 79810 = true := by kernel_check_true
private theorem target79810 : target (flat 79810) = 30634 := of_decide_eq_true (by kernel_check_true)

private theorem move79811 : moveTest 79811 = true := by kernel_check_true
private theorem target79811 : target (flat 79811) = 30619 := of_decide_eq_true (by kernel_check_true)

private theorem move79812 : moveTest 79812 = true := by kernel_check_true
private theorem target79812 : target (flat 79812) = 30598 := of_decide_eq_true (by kernel_check_true)

private theorem move79813 : moveTest 79813 = true := by kernel_check_true
private theorem target79813 : target (flat 79813) = 30607 := of_decide_eq_true (by kernel_check_true)

private theorem move79814 : moveTest 79814 = true := by kernel_check_true
private theorem target79814 : target (flat 79814) = 30634 := of_decide_eq_true (by kernel_check_true)

private theorem move79815 : moveTest 79815 = true := by kernel_check_true
private theorem target79815 : target (flat 79815) = 30619 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 79808 ≤ a) (hi : a < 79816) :
    CheckedAddress a := by
  have choice : a = 79808 ∨ a = 79809 ∨ a = 79810 ∨ a = 79811 ∨ a = 79812 ∨ a = 79813 ∨ a = 79814 ∨ a = 79815 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79808]
    exact ⟨move79808, price30598⟩
  · unfold CheckedAddress
    rw [target79809]
    exact ⟨move79809, price30607⟩
  · unfold CheckedAddress
    rw [target79810]
    exact ⟨move79810, price30634⟩
  · unfold CheckedAddress
    rw [target79811]
    exact ⟨move79811, price30619⟩
  · unfold CheckedAddress
    rw [target79812]
    exact ⟨move79812, price30598⟩
  · unfold CheckedAddress
    rw [target79813]
    exact ⟨move79813, price30607⟩
  · unfold CheckedAddress
    rw [target79814]
    exact ⟨move79814, price30634⟩
  · unfold CheckedAddress
    rw [target79815]
    exact ⟨move79815, price30619⟩

end Levine.RankThreeLowCharts.Chart504
