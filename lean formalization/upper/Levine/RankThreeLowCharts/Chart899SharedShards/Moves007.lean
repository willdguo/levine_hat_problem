import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101271 : moveTest 101271 = true := by kernel_check_true
private theorem target101271 : target (flat 101271) = 43594 := of_decide_eq_true (by kernel_check_true)

private theorem move101272 : moveTest 101272 = true := by kernel_check_true
private theorem target101272 : target (flat 101272) = 43579 := of_decide_eq_true (by kernel_check_true)

private theorem move101273 : moveTest 101273 = true := by kernel_check_true
private theorem target101273 : target (flat 101273) = 43586 := of_decide_eq_true (by kernel_check_true)

private theorem move101274 : moveTest 101274 = true := by kernel_check_true
private theorem target101274 : target (flat 101274) = 43590 := of_decide_eq_true (by kernel_check_true)

private theorem move101275 : moveTest 101275 = true := by kernel_check_true
private theorem target101275 : target (flat 101275) = 43590 := of_decide_eq_true (by kernel_check_true)

private theorem move101276 : moveTest 101276 = true := by kernel_check_true
private theorem target101276 : target (flat 101276) = 43584 := of_decide_eq_true (by kernel_check_true)

private theorem move101277 : moveTest 101277 = true := by kernel_check_true
private theorem target101277 : target (flat 101277) = 43584 := of_decide_eq_true (by kernel_check_true)

private theorem move101278 : moveTest 101278 = true := by kernel_check_true
private theorem target101278 : target (flat 101278) = 43591 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 101271 ≤ a) (hi : a < 101279) :
    CheckedAddress a := by
  have choice : a = 101271 ∨ a = 101272 ∨ a = 101273 ∨ a = 101274 ∨ a = 101275 ∨ a = 101276 ∨ a = 101277 ∨ a = 101278 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101271]
    exact ⟨move101271, price43594⟩
  · unfold CheckedAddress
    rw [target101272]
    exact ⟨move101272, price43579⟩
  · unfold CheckedAddress
    rw [target101273]
    exact ⟨move101273, price43586⟩
  · unfold CheckedAddress
    rw [target101274]
    exact ⟨move101274, price43590⟩
  · unfold CheckedAddress
    rw [target101275]
    exact ⟨move101275, price43590⟩
  · unfold CheckedAddress
    rw [target101276]
    exact ⟨move101276, price43584⟩
  · unfold CheckedAddress
    rw [target101277]
    exact ⟨move101277, price43584⟩
  · unfold CheckedAddress
    rw [target101278]
    exact ⟨move101278, price43591⟩

end Levine.RankThreeLowCharts.Chart899
