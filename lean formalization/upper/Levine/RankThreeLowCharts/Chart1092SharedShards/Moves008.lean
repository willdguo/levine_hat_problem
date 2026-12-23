import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109061 : moveTest 109061 = true := by kernel_check_true
private theorem target109061 : target (flat 109061) = 45801 := of_decide_eq_true (by kernel_check_true)

private theorem move109062 : moveTest 109062 = true := by kernel_check_true
private theorem target109062 : target (flat 109062) = 45831 := of_decide_eq_true (by kernel_check_true)

private theorem move109063 : moveTest 109063 = true := by kernel_check_true
private theorem target109063 : target (flat 109063) = 45830 := of_decide_eq_true (by kernel_check_true)

private theorem move109064 : moveTest 109064 = true := by kernel_check_true
private theorem target109064 : target (flat 109064) = 45802 := of_decide_eq_true (by kernel_check_true)

private theorem move109065 : moveTest 109065 = true := by kernel_check_true
private theorem target109065 : target (flat 109065) = 45801 := of_decide_eq_true (by kernel_check_true)

private theorem move109066 : moveTest 109066 = true := by kernel_check_true
private theorem target109066 : target (flat 109066) = 45830 := of_decide_eq_true (by kernel_check_true)

private theorem move109067 : moveTest 109067 = true := by kernel_check_true
private theorem target109067 : target (flat 109067) = 45807 := of_decide_eq_true (by kernel_check_true)

private theorem move109068 : moveTest 109068 = true := by kernel_check_true
private theorem target109068 : target (flat 109068) = 45806 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 109061 ≤ a) (hi : a < 109069) :
    CheckedAddress a := by
  have choice : a = 109061 ∨ a = 109062 ∨ a = 109063 ∨ a = 109064 ∨ a = 109065 ∨ a = 109066 ∨ a = 109067 ∨ a = 109068 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109061]
    exact ⟨move109061, price45801⟩
  · unfold CheckedAddress
    rw [target109062]
    exact ⟨move109062, price45831⟩
  · unfold CheckedAddress
    rw [target109063]
    exact ⟨move109063, price45830⟩
  · unfold CheckedAddress
    rw [target109064]
    exact ⟨move109064, price45802⟩
  · unfold CheckedAddress
    rw [target109065]
    exact ⟨move109065, price45801⟩
  · unfold CheckedAddress
    rw [target109066]
    exact ⟨move109066, price45830⟩
  · unfold CheckedAddress
    rw [target109067]
    exact ⟨move109067, price45807⟩
  · unfold CheckedAddress
    rw [target109068]
    exact ⟨move109068, price45806⟩

end Levine.RankThreeLowCharts.Chart1092
