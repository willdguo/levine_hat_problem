import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89208 : moveTest 89208 = true := by kernel_check_true
private theorem target89208 : target (flat 89208) = 36397 := of_decide_eq_true (by kernel_check_true)

private theorem move89209 : moveTest 89209 = true := by kernel_check_true
private theorem target89209 : target (flat 89209) = 36382 := of_decide_eq_true (by kernel_check_true)

private theorem move89210 : moveTest 89210 = true := by kernel_check_true
private theorem target89210 : target (flat 89210) = 36386 := of_decide_eq_true (by kernel_check_true)

private theorem move89211 : moveTest 89211 = true := by kernel_check_true
private theorem target89211 : target (flat 89211) = 36401 := of_decide_eq_true (by kernel_check_true)

private theorem move89212 : moveTest 89212 = true := by kernel_check_true
private theorem target89212 : target (flat 89212) = 36412 := of_decide_eq_true (by kernel_check_true)

private theorem move89213 : moveTest 89213 = true := by kernel_check_true
private theorem target89213 : target (flat 89213) = 36408 := of_decide_eq_true (by kernel_check_true)

private theorem move89214 : moveTest 89214 = true := by kernel_check_true
private theorem target89214 : target (flat 89214) = 36396 := of_decide_eq_true (by kernel_check_true)

private theorem move89215 : moveTest 89215 = true := by kernel_check_true
private theorem target89215 : target (flat 89215) = 36410 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 89208 ≤ a) (hi : a < 89216) :
    CheckedAddress a := by
  have choice : a = 89208 ∨ a = 89209 ∨ a = 89210 ∨ a = 89211 ∨ a = 89212 ∨ a = 89213 ∨ a = 89214 ∨ a = 89215 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89208]
    exact ⟨move89208, price36397⟩
  · unfold CheckedAddress
    rw [target89209]
    exact ⟨move89209, price36382⟩
  · unfold CheckedAddress
    rw [target89210]
    exact ⟨move89210, price36386⟩
  · unfold CheckedAddress
    rw [target89211]
    exact ⟨move89211, price36401⟩
  · unfold CheckedAddress
    rw [target89212]
    exact ⟨move89212, price36412⟩
  · unfold CheckedAddress
    rw [target89213]
    exact ⟨move89213, price36408⟩
  · unfold CheckedAddress
    rw [target89214]
    exact ⟨move89214, price36396⟩
  · unfold CheckedAddress
    rw [target89215]
    exact ⟨move89215, price36410⟩

end Levine.RankThreeLowCharts.Chart648
