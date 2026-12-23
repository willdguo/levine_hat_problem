import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115699 : moveTest 115699 = true := by kernel_check_true
private theorem target115699 : target (flat 115699) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115700 : moveTest 115700 = true := by kernel_check_true
private theorem target115700 : target (flat 115700) = 50471 := of_decide_eq_true (by kernel_check_true)

private theorem move115701 : moveTest 115701 = true := by kernel_check_true
private theorem target115701 : target (flat 115701) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115702 : moveTest 115702 = true := by kernel_check_true
private theorem target115702 : target (flat 115702) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115703 : moveTest 115703 = true := by kernel_check_true
private theorem target115703 : target (flat 115703) = 50459 := of_decide_eq_true (by kernel_check_true)

private theorem move115704 : moveTest 115704 = true := by kernel_check_true
private theorem target115704 : target (flat 115704) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115705 : moveTest 115705 = true := by kernel_check_true
private theorem target115705 : target (flat 115705) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115706 : moveTest 115706 = true := by kernel_check_true
private theorem target115706 : target (flat 115706) = 50459 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 115699 ≤ a) (hi : a < 115707) :
    CheckedAddress a := by
  have choice : a = 115699 ∨ a = 115700 ∨ a = 115701 ∨ a = 115702 ∨ a = 115703 ∨ a = 115704 ∨ a = 115705 ∨ a = 115706 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115699]
    exact ⟨move115699, price50471⟩
  · unfold CheckedAddress
    rw [target115700]
    exact ⟨move115700, price50471⟩
  · unfold CheckedAddress
    rw [target115701]
    exact ⟨move115701, price50480⟩
  · unfold CheckedAddress
    rw [target115702]
    exact ⟨move115702, price50480⟩
  · unfold CheckedAddress
    rw [target115703]
    exact ⟨move115703, price50459⟩
  · unfold CheckedAddress
    rw [target115704]
    exact ⟨move115704, price50480⟩
  · unfold CheckedAddress
    rw [target115705]
    exact ⟨move115705, price50480⟩
  · unfold CheckedAddress
    rw [target115706]
    exact ⟨move115706, price50459⟩

end Levine.RankThreeLowCharts.Chart1514
