import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105463 : moveTest 105463 = true := by kernel_check_true
private theorem target105463 : target (flat 105463) = 45253 := of_decide_eq_true (by kernel_check_true)

private theorem move105464 : moveTest 105464 = true := by kernel_check_true
private theorem target105464 : target (flat 105464) = 45253 := of_decide_eq_true (by kernel_check_true)

private theorem move105465 : moveTest 105465 = true := by kernel_check_true
private theorem target105465 : target (flat 105465) = 45254 := of_decide_eq_true (by kernel_check_true)

private theorem move105466 : moveTest 105466 = true := by kernel_check_true
private theorem target105466 : target (flat 105466) = 45259 := of_decide_eq_true (by kernel_check_true)

private theorem move105467 : moveTest 105467 = true := by kernel_check_true
private theorem target105467 : target (flat 105467) = 45259 := of_decide_eq_true (by kernel_check_true)

private theorem move105468 : moveTest 105468 = true := by kernel_check_true
private theorem target105468 : target (flat 105468) = 45271 := of_decide_eq_true (by kernel_check_true)

private theorem move105469 : moveTest 105469 = true := by kernel_check_true
private theorem target105469 : target (flat 105469) = 45272 := of_decide_eq_true (by kernel_check_true)

private theorem move105470 : moveTest 105470 = true := by kernel_check_true
private theorem target105470 : target (flat 105470) = 45260 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 105463 ≤ a) (hi : a < 105471) :
    CheckedAddress a := by
  have choice : a = 105463 ∨ a = 105464 ∨ a = 105465 ∨ a = 105466 ∨ a = 105467 ∨ a = 105468 ∨ a = 105469 ∨ a = 105470 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105463]
    exact ⟨move105463, price45253⟩
  · unfold CheckedAddress
    rw [target105464]
    exact ⟨move105464, price45253⟩
  · unfold CheckedAddress
    rw [target105465]
    exact ⟨move105465, price45254⟩
  · unfold CheckedAddress
    rw [target105466]
    exact ⟨move105466, price45259⟩
  · unfold CheckedAddress
    rw [target105467]
    exact ⟨move105467, price45259⟩
  · unfold CheckedAddress
    rw [target105468]
    exact ⟨move105468, price45271⟩
  · unfold CheckedAddress
    rw [target105469]
    exact ⟨move105469, price45272⟩
  · unfold CheckedAddress
    rw [target105470]
    exact ⟨move105470, price45260⟩

end Levine.RankThreeLowCharts.Chart1034
