import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107595 : moveTest 107595 = true := by kernel_check_true
private theorem target107595 : target (flat 107595) = 45391 := of_decide_eq_true (by kernel_check_true)

private theorem move107596 : moveTest 107596 = true := by kernel_check_true
private theorem target107596 : target (flat 107596) = 45400 := of_decide_eq_true (by kernel_check_true)

private theorem move107597 : moveTest 107597 = true := by kernel_check_true
private theorem target107597 : target (flat 107597) = 45404 := of_decide_eq_true (by kernel_check_true)

private theorem move107598 : moveTest 107598 = true := by kernel_check_true
private theorem target107598 : target (flat 107598) = 45390 := of_decide_eq_true (by kernel_check_true)

private theorem move107599 : moveTest 107599 = true := by kernel_check_true
private theorem target107599 : target (flat 107599) = 45400 := of_decide_eq_true (by kernel_check_true)

private theorem move107600 : moveTest 107600 = true := by kernel_check_true
private theorem target107600 : target (flat 107600) = 45404 := of_decide_eq_true (by kernel_check_true)

private theorem move107601 : moveTest 107601 = true := by kernel_check_true
private theorem target107601 : target (flat 107601) = 45391 := of_decide_eq_true (by kernel_check_true)

private theorem move107602 : moveTest 107602 = true := by kernel_check_true
private theorem target107602 : target (flat 107602) = 45390 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 107595 ≤ a) (hi : a < 107603) :
    CheckedAddress a := by
  have choice : a = 107595 ∨ a = 107596 ∨ a = 107597 ∨ a = 107598 ∨ a = 107599 ∨ a = 107600 ∨ a = 107601 ∨ a = 107602 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107595]
    exact ⟨move107595, price45391⟩
  · unfold CheckedAddress
    rw [target107596]
    exact ⟨move107596, price45400⟩
  · unfold CheckedAddress
    rw [target107597]
    exact ⟨move107597, price45404⟩
  · unfold CheckedAddress
    rw [target107598]
    exact ⟨move107598, price45390⟩
  · unfold CheckedAddress
    rw [target107599]
    exact ⟨move107599, price45400⟩
  · unfold CheckedAddress
    rw [target107600]
    exact ⟨move107600, price45404⟩
  · unfold CheckedAddress
    rw [target107601]
    exact ⟨move107601, price45391⟩
  · unfold CheckedAddress
    rw [target107602]
    exact ⟨move107602, price45390⟩

end Levine.RankThreeLowCharts.Chart1048
