import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50107 : moveTest 50107 = true := by kernel_check_true
private theorem target50107 : target (flat 50107) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50108 : moveTest 50108 = true := by kernel_check_true
private theorem target50108 : target (flat 50108) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50109 : moveTest 50109 = true := by kernel_check_true
private theorem target50109 : target (flat 50109) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50110 : moveTest 50110 = true := by kernel_check_true
private theorem target50110 : target (flat 50110) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50111 : moveTest 50111 = true := by kernel_check_true
private theorem target50111 : target (flat 50111) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50112 : moveTest 50112 = true := by kernel_check_true
private theorem target50112 : target (flat 50112) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50113 : moveTest 50113 = true := by kernel_check_true
private theorem target50113 : target (flat 50113) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50114 : moveTest 50114 = true := by kernel_check_true
private theorem target50114 : target (flat 50114) = 17108 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 50107 ≤ a) (hi : a < 50115) :
    CheckedAddress a := by
  have choice : a = 50107 ∨ a = 50108 ∨ a = 50109 ∨ a = 50110 ∨ a = 50111 ∨ a = 50112 ∨ a = 50113 ∨ a = 50114 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50107]
    exact ⟨move50107, price17122⟩
  · unfold CheckedAddress
    rw [target50108]
    exact ⟨move50108, price17110⟩
  · unfold CheckedAddress
    rw [target50109]
    exact ⟨move50109, price17129⟩
  · unfold CheckedAddress
    rw [target50110]
    exact ⟨move50110, price17113⟩
  · unfold CheckedAddress
    rw [target50111]
    exact ⟨move50111, price17130⟩
  · unfold CheckedAddress
    rw [target50112]
    exact ⟨move50112, price17123⟩
  · unfold CheckedAddress
    rw [target50113]
    exact ⟨move50113, price17125⟩
  · unfold CheckedAddress
    rw [target50114]
    exact ⟨move50114, price17108⟩

end Levine.RankThreeLowCharts.Chart245
