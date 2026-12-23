import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62342 : moveTest 62342 = true := by kernel_check_true
private theorem target62342 : target (flat 62342) = 21102 := of_decide_eq_true (by kernel_check_true)

private theorem move62343 : moveTest 62343 = true := by kernel_check_true
private theorem target62343 : target (flat 62343) = 21110 := of_decide_eq_true (by kernel_check_true)

private theorem move62344 : moveTest 62344 = true := by kernel_check_true
private theorem target62344 : target (flat 62344) = 21112 := of_decide_eq_true (by kernel_check_true)

private theorem move62345 : moveTest 62345 = true := by kernel_check_true
private theorem target62345 : target (flat 62345) = 21103 := of_decide_eq_true (by kernel_check_true)

private theorem move62346 : moveTest 62346 = true := by kernel_check_true
private theorem target62346 : target (flat 62346) = 21113 := of_decide_eq_true (by kernel_check_true)

private theorem move62347 : moveTest 62347 = true := by kernel_check_true
private theorem target62347 : target (flat 62347) = 21112 := of_decide_eq_true (by kernel_check_true)

private theorem move62348 : moveTest 62348 = true := by kernel_check_true
private theorem target62348 : target (flat 62348) = 21103 := of_decide_eq_true (by kernel_check_true)

private theorem move62349 : moveTest 62349 = true := by kernel_check_true
private theorem target62349 : target (flat 62349) = 21113 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 62342 ≤ a) (hi : a < 62350) :
    CheckedAddress a := by
  have choice : a = 62342 ∨ a = 62343 ∨ a = 62344 ∨ a = 62345 ∨ a = 62346 ∨ a = 62347 ∨ a = 62348 ∨ a = 62349 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62342]
    exact ⟨move62342, price21102⟩
  · unfold CheckedAddress
    rw [target62343]
    exact ⟨move62343, price21110⟩
  · unfold CheckedAddress
    rw [target62344]
    exact ⟨move62344, price21112⟩
  · unfold CheckedAddress
    rw [target62345]
    exact ⟨move62345, price21103⟩
  · unfold CheckedAddress
    rw [target62346]
    exact ⟨move62346, price21113⟩
  · unfold CheckedAddress
    rw [target62347]
    exact ⟨move62347, price21112⟩
  · unfold CheckedAddress
    rw [target62348]
    exact ⟨move62348, price21103⟩
  · unfold CheckedAddress
    rw [target62349]
    exact ⟨move62349, price21113⟩

end Levine.RankThreeLowCharts.Chart349
