import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105455 : moveTest 105455 = true := by kernel_check_true
private theorem target105455 : target (flat 105455) = 45258 := of_decide_eq_true (by kernel_check_true)

private theorem move105456 : moveTest 105456 = true := by kernel_check_true
private theorem target105456 : target (flat 105456) = 45258 := of_decide_eq_true (by kernel_check_true)

private theorem move105457 : moveTest 105457 = true := by kernel_check_true
private theorem target105457 : target (flat 105457) = 45270 := of_decide_eq_true (by kernel_check_true)

private theorem move105458 : moveTest 105458 = true := by kernel_check_true
private theorem target105458 : target (flat 105458) = 45269 := of_decide_eq_true (by kernel_check_true)

private theorem move105459 : moveTest 105459 = true := by kernel_check_true
private theorem target105459 : target (flat 105459) = 45257 := of_decide_eq_true (by kernel_check_true)

private theorem move105460 : moveTest 105460 = true := by kernel_check_true
private theorem target105460 : target (flat 105460) = 45270 := of_decide_eq_true (by kernel_check_true)

private theorem move105461 : moveTest 105461 = true := by kernel_check_true
private theorem target105461 : target (flat 105461) = 45269 := of_decide_eq_true (by kernel_check_true)

private theorem move105462 : moveTest 105462 = true := by kernel_check_true
private theorem target105462 : target (flat 105462) = 45257 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 105455 ≤ a) (hi : a < 105463) :
    CheckedAddress a := by
  have choice : a = 105455 ∨ a = 105456 ∨ a = 105457 ∨ a = 105458 ∨ a = 105459 ∨ a = 105460 ∨ a = 105461 ∨ a = 105462 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105455]
    exact ⟨move105455, price45258⟩
  · unfold CheckedAddress
    rw [target105456]
    exact ⟨move105456, price45258⟩
  · unfold CheckedAddress
    rw [target105457]
    exact ⟨move105457, price45270⟩
  · unfold CheckedAddress
    rw [target105458]
    exact ⟨move105458, price45269⟩
  · unfold CheckedAddress
    rw [target105459]
    exact ⟨move105459, price45257⟩
  · unfold CheckedAddress
    rw [target105460]
    exact ⟨move105460, price45270⟩
  · unfold CheckedAddress
    rw [target105461]
    exact ⟨move105461, price45269⟩
  · unfold CheckedAddress
    rw [target105462]
    exact ⟨move105462, price45257⟩

end Levine.RankThreeLowCharts.Chart1034
