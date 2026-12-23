import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100118 : moveTest 100118 = true := by kernel_check_true
private theorem target100118 : target (flat 100118) = 42703 := of_decide_eq_true (by kernel_check_true)

private theorem move100119 : moveTest 100119 = true := by kernel_check_true
private theorem target100119 : target (flat 100119) = 42685 := of_decide_eq_true (by kernel_check_true)

private theorem move100120 : moveTest 100120 = true := by kernel_check_true
private theorem target100120 : target (flat 100120) = 42709 := of_decide_eq_true (by kernel_check_true)

private theorem move100121 : moveTest 100121 = true := by kernel_check_true
private theorem target100121 : target (flat 100121) = 42715 := of_decide_eq_true (by kernel_check_true)

private theorem move100122 : moveTest 100122 = true := by kernel_check_true
private theorem target100122 : target (flat 100122) = 42679 := of_decide_eq_true (by kernel_check_true)

private theorem move100123 : moveTest 100123 = true := by kernel_check_true
private theorem target100123 : target (flat 100123) = 42675 := of_decide_eq_true (by kernel_check_true)

private theorem move100124 : moveTest 100124 = true := by kernel_check_true
private theorem target100124 : target (flat 100124) = 42684 := of_decide_eq_true (by kernel_check_true)

private theorem move100125 : moveTest 100125 = true := by kernel_check_true
private theorem target100125 : target (flat 100125) = 42702 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 100118 ≤ a) (hi : a < 100126) :
    CheckedAddress a := by
  have choice : a = 100118 ∨ a = 100119 ∨ a = 100120 ∨ a = 100121 ∨ a = 100122 ∨ a = 100123 ∨ a = 100124 ∨ a = 100125 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100118]
    exact ⟨move100118, price42703⟩
  · unfold CheckedAddress
    rw [target100119]
    exact ⟨move100119, price42685⟩
  · unfold CheckedAddress
    rw [target100120]
    exact ⟨move100120, price42709⟩
  · unfold CheckedAddress
    rw [target100121]
    exact ⟨move100121, price42715⟩
  · unfold CheckedAddress
    rw [target100122]
    exact ⟨move100122, price42679⟩
  · unfold CheckedAddress
    rw [target100123]
    exact ⟨move100123, price42675⟩
  · unfold CheckedAddress
    rw [target100124]
    exact ⟨move100124, price42684⟩
  · unfold CheckedAddress
    rw [target100125]
    exact ⟨move100125, price42702⟩

end Levine.RankThreeLowCharts.Chart889
