import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50139 : moveTest 50139 = true := by kernel_check_true
private theorem target50139 : target (flat 50139) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50140 : moveTest 50140 = true := by kernel_check_true
private theorem target50140 : target (flat 50140) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50141 : moveTest 50141 = true := by kernel_check_true
private theorem target50141 : target (flat 50141) = 17124 := of_decide_eq_true (by kernel_check_true)

private theorem move50142 : moveTest 50142 = true := by kernel_check_true
private theorem target50142 : target (flat 50142) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50143 : moveTest 50143 = true := by kernel_check_true
private theorem target50143 : target (flat 50143) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50144 : moveTest 50144 = true := by kernel_check_true
private theorem target50144 : target (flat 50144) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50145 : moveTest 50145 = true := by kernel_check_true
private theorem target50145 : target (flat 50145) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50146 : moveTest 50146 = true := by kernel_check_true
private theorem target50146 : target (flat 50146) = 17125 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 50139 ≤ a) (hi : a < 50147) :
    CheckedAddress a := by
  have choice : a = 50139 ∨ a = 50140 ∨ a = 50141 ∨ a = 50142 ∨ a = 50143 ∨ a = 50144 ∨ a = 50145 ∨ a = 50146 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50139]
    exact ⟨move50139, price17123⟩
  · unfold CheckedAddress
    rw [target50140]
    exact ⟨move50140, price17125⟩
  · unfold CheckedAddress
    rw [target50141]
    exact ⟨move50141, price17124⟩
  · unfold CheckedAddress
    rw [target50142]
    exact ⟨move50142, price17122⟩
  · unfold CheckedAddress
    rw [target50143]
    exact ⟨move50143, price17110⟩
  · unfold CheckedAddress
    rw [target50144]
    exact ⟨move50144, price17129⟩
  · unfold CheckedAddress
    rw [target50145]
    exact ⟨move50145, price17113⟩
  · unfold CheckedAddress
    rw [target50146]
    exact ⟨move50146, price17125⟩

end Levine.RankThreeLowCharts.Chart245
