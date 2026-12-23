import Levine.RankThreeLowCharts.Chart648SharedShards.Input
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

private theorem move89184 : moveTest 89184 = true := by kernel_check_true
private theorem target89184 : target (flat 89184) = 36386 := of_decide_eq_true (by kernel_check_true)

private theorem move89185 : moveTest 89185 = true := by kernel_check_true
private theorem target89185 : target (flat 89185) = 36401 := of_decide_eq_true (by kernel_check_true)

private theorem move89186 : moveTest 89186 = true := by kernel_check_true
private theorem target89186 : target (flat 89186) = 36409 := of_decide_eq_true (by kernel_check_true)

private theorem move89187 : moveTest 89187 = true := by kernel_check_true
private theorem target89187 : target (flat 89187) = 36408 := of_decide_eq_true (by kernel_check_true)

private theorem move89188 : moveTest 89188 = true := by kernel_check_true
private theorem target89188 : target (flat 89188) = 36410 := of_decide_eq_true (by kernel_check_true)

private theorem move89189 : moveTest 89189 = true := by kernel_check_true
private theorem target89189 : target (flat 89189) = 36412 := of_decide_eq_true (by kernel_check_true)

private theorem move89190 : moveTest 89190 = true := by kernel_check_true
private theorem target89190 : target (flat 89190) = 36397 := of_decide_eq_true (by kernel_check_true)

private theorem move89191 : moveTest 89191 = true := by kernel_check_true
private theorem target89191 : target (flat 89191) = 36396 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 89184 ≤ a) (hi : a < 89192) :
    CheckedAddress a := by
  have choice : a = 89184 ∨ a = 89185 ∨ a = 89186 ∨ a = 89187 ∨ a = 89188 ∨ a = 89189 ∨ a = 89190 ∨ a = 89191 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89184]
    exact ⟨move89184, price36386⟩
  · unfold CheckedAddress
    rw [target89185]
    exact ⟨move89185, price36401⟩
  · unfold CheckedAddress
    rw [target89186]
    exact ⟨move89186, price36409⟩
  · unfold CheckedAddress
    rw [target89187]
    exact ⟨move89187, price36408⟩
  · unfold CheckedAddress
    rw [target89188]
    exact ⟨move89188, price36410⟩
  · unfold CheckedAddress
    rw [target89189]
    exact ⟨move89189, price36412⟩
  · unfold CheckedAddress
    rw [target89190]
    exact ⟨move89190, price36397⟩
  · unfold CheckedAddress
    rw [target89191]
    exact ⟨move89191, price36396⟩

end Levine.RankThreeLowCharts.Chart648
