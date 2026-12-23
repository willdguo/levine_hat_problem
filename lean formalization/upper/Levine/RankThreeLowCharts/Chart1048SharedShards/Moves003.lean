import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107611 : moveTest 107611 = true := by kernel_check_true
private theorem target107611 : target (flat 107611) = 45395 := of_decide_eq_true (by kernel_check_true)

private theorem move107612 : moveTest 107612 = true := by kernel_check_true
private theorem target107612 : target (flat 107612) = 45422 := of_decide_eq_true (by kernel_check_true)

private theorem move107613 : moveTest 107613 = true := by kernel_check_true
private theorem target107613 : target (flat 107613) = 45410 := of_decide_eq_true (by kernel_check_true)

private theorem move107614 : moveTest 107614 = true := by kernel_check_true
private theorem target107614 : target (flat 107614) = 45406 := of_decide_eq_true (by kernel_check_true)

private theorem move107615 : moveTest 107615 = true := by kernel_check_true
private theorem target107615 : target (flat 107615) = 45429 := of_decide_eq_true (by kernel_check_true)

private theorem move107616 : moveTest 107616 = true := by kernel_check_true
private theorem target107616 : target (flat 107616) = 45424 := of_decide_eq_true (by kernel_check_true)

private theorem move107617 : moveTest 107617 = true := by kernel_check_true
private theorem target107617 : target (flat 107617) = 45409 := of_decide_eq_true (by kernel_check_true)

private theorem move107618 : moveTest 107618 = true := by kernel_check_true
private theorem target107618 : target (flat 107618) = 45409 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 107611 ≤ a) (hi : a < 107619) :
    CheckedAddress a := by
  have choice : a = 107611 ∨ a = 107612 ∨ a = 107613 ∨ a = 107614 ∨ a = 107615 ∨ a = 107616 ∨ a = 107617 ∨ a = 107618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107611]
    exact ⟨move107611, price45395⟩
  · unfold CheckedAddress
    rw [target107612]
    exact ⟨move107612, price45422⟩
  · unfold CheckedAddress
    rw [target107613]
    exact ⟨move107613, price45410⟩
  · unfold CheckedAddress
    rw [target107614]
    exact ⟨move107614, price45406⟩
  · unfold CheckedAddress
    rw [target107615]
    exact ⟨move107615, price45429⟩
  · unfold CheckedAddress
    rw [target107616]
    exact ⟨move107616, price45424⟩
  · unfold CheckedAddress
    rw [target107617]
    exact ⟨move107617, price45409⟩
  · unfold CheckedAddress
    rw [target107618]
    exact ⟨move107618, price45409⟩

end Levine.RankThreeLowCharts.Chart1048
