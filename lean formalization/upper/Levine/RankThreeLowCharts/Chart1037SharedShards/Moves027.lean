import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106823 : moveTest 106823 = true := by kernel_check_true
private theorem target106823 : target (flat 106823) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106824 : moveTest 106824 = true := by kernel_check_true
private theorem target106824 : target (flat 106824) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106825 : moveTest 106825 = true := by kernel_check_true
private theorem target106825 : target (flat 106825) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106826 : moveTest 106826 = true := by kernel_check_true
private theorem target106826 : target (flat 106826) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106827 : moveTest 106827 = true := by kernel_check_true
private theorem target106827 : target (flat 106827) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106828 : moveTest 106828 = true := by kernel_check_true
private theorem target106828 : target (flat 106828) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106829 : moveTest 106829 = true := by kernel_check_true
private theorem target106829 : target (flat 106829) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106830 : moveTest 106830 = true := by kernel_check_true
private theorem target106830 : target (flat 106830) = 45350 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 106823 ≤ a) (hi : a < 106831) :
    CheckedAddress a := by
  have choice : a = 106823 ∨ a = 106824 ∨ a = 106825 ∨ a = 106826 ∨ a = 106827 ∨ a = 106828 ∨ a = 106829 ∨ a = 106830 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106823]
    exact ⟨move106823, price45339⟩
  · unfold CheckedAddress
    rw [target106824]
    exact ⟨move106824, price45348⟩
  · unfold CheckedAddress
    rw [target106825]
    exact ⟨move106825, price45350⟩
  · unfold CheckedAddress
    rw [target106826]
    exact ⟨move106826, price45339⟩
  · unfold CheckedAddress
    rw [target106827]
    exact ⟨move106827, price45348⟩
  · unfold CheckedAddress
    rw [target106828]
    exact ⟨move106828, price45349⟩
  · unfold CheckedAddress
    rw [target106829]
    exact ⟨move106829, price45349⟩
  · unfold CheckedAddress
    rw [target106830]
    exact ⟨move106830, price45350⟩

end Levine.RankThreeLowCharts.Chart1037
