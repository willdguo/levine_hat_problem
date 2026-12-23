import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89264 : moveTest 89264 = true := by kernel_check_true
private theorem target89264 : target (flat 89264) = 36383 := of_decide_eq_true (by kernel_check_true)

private theorem move89265 : moveTest 89265 = true := by kernel_check_true
private theorem target89265 : target (flat 89265) = 36405 := of_decide_eq_true (by kernel_check_true)

private theorem move89266 : moveTest 89266 = true := by kernel_check_true
private theorem target89266 : target (flat 89266) = 36399 := of_decide_eq_true (by kernel_check_true)

private theorem move89267 : moveTest 89267 = true := by kernel_check_true
private theorem target89267 : target (flat 89267) = 36404 := of_decide_eq_true (by kernel_check_true)

private theorem move89268 : moveTest 89268 = true := by kernel_check_true
private theorem target89268 : target (flat 89268) = 36413 := of_decide_eq_true (by kernel_check_true)

private theorem move89269 : moveTest 89269 = true := by kernel_check_true
private theorem target89269 : target (flat 89269) = 36416 := of_decide_eq_true (by kernel_check_true)

private theorem move89270 : moveTest 89270 = true := by kernel_check_true
private theorem target89270 : target (flat 89270) = 36393 := of_decide_eq_true (by kernel_check_true)

private theorem move89271 : moveTest 89271 = true := by kernel_check_true
private theorem target89271 : target (flat 89271) = 36392 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 89264 ≤ a) (hi : a < 89272) :
    CheckedAddress a := by
  have choice : a = 89264 ∨ a = 89265 ∨ a = 89266 ∨ a = 89267 ∨ a = 89268 ∨ a = 89269 ∨ a = 89270 ∨ a = 89271 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89264]
    exact ⟨move89264, price36383⟩
  · unfold CheckedAddress
    rw [target89265]
    exact ⟨move89265, price36405⟩
  · unfold CheckedAddress
    rw [target89266]
    exact ⟨move89266, price36399⟩
  · unfold CheckedAddress
    rw [target89267]
    exact ⟨move89267, price36404⟩
  · unfold CheckedAddress
    rw [target89268]
    exact ⟨move89268, price36413⟩
  · unfold CheckedAddress
    rw [target89269]
    exact ⟨move89269, price36416⟩
  · unfold CheckedAddress
    rw [target89270]
    exact ⟨move89270, price36393⟩
  · unfold CheckedAddress
    rw [target89271]
    exact ⟨move89271, price36392⟩

end Levine.RankThreeLowCharts.Chart648
