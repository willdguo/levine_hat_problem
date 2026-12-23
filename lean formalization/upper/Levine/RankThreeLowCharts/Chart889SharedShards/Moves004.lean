import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100110 : moveTest 100110 = true := by kernel_check_true
private theorem target100110 : target (flat 100110) = 42694 := of_decide_eq_true (by kernel_check_true)

private theorem move100111 : moveTest 100111 = true := by kernel_check_true
private theorem target100111 : target (flat 100111) = 42700 := of_decide_eq_true (by kernel_check_true)

private theorem move100112 : moveTest 100112 = true := by kernel_check_true
private theorem target100112 : target (flat 100112) = 42704 := of_decide_eq_true (by kernel_check_true)

private theorem move100113 : moveTest 100113 = true := by kernel_check_true
private theorem target100113 : target (flat 100113) = 42698 := of_decide_eq_true (by kernel_check_true)

private theorem move100114 : moveTest 100114 = true := by kernel_check_true
private theorem target100114 : target (flat 100114) = 42680 := of_decide_eq_true (by kernel_check_true)

private theorem move100115 : moveTest 100115 = true := by kernel_check_true
private theorem target100115 : target (flat 100115) = 42676 := of_decide_eq_true (by kernel_check_true)

private theorem move100116 : moveTest 100116 = true := by kernel_check_true
private theorem target100116 : target (flat 100116) = 42686 := of_decide_eq_true (by kernel_check_true)

private theorem move100117 : moveTest 100117 = true := by kernel_check_true
private theorem target100117 : target (flat 100117) = 42710 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 100110 ≤ a) (hi : a < 100118) :
    CheckedAddress a := by
  have choice : a = 100110 ∨ a = 100111 ∨ a = 100112 ∨ a = 100113 ∨ a = 100114 ∨ a = 100115 ∨ a = 100116 ∨ a = 100117 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100110]
    exact ⟨move100110, price42694⟩
  · unfold CheckedAddress
    rw [target100111]
    exact ⟨move100111, price42700⟩
  · unfold CheckedAddress
    rw [target100112]
    exact ⟨move100112, price42704⟩
  · unfold CheckedAddress
    rw [target100113]
    exact ⟨move100113, price42698⟩
  · unfold CheckedAddress
    rw [target100114]
    exact ⟨move100114, price42680⟩
  · unfold CheckedAddress
    rw [target100115]
    exact ⟨move100115, price42676⟩
  · unfold CheckedAddress
    rw [target100116]
    exact ⟨move100116, price42686⟩
  · unfold CheckedAddress
    rw [target100117]
    exact ⟨move100117, price42710⟩

end Levine.RankThreeLowCharts.Chart889
