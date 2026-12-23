import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57553 : moveTest 57553 = true := by kernel_check_true
private theorem target57553 : target (flat 57553) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57554 : moveTest 57554 = true := by kernel_check_true
private theorem target57554 : target (flat 57554) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57555 : moveTest 57555 = true := by kernel_check_true
private theorem target57555 : target (flat 57555) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57556 : moveTest 57556 = true := by kernel_check_true
private theorem target57556 : target (flat 57556) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57557 : moveTest 57557 = true := by kernel_check_true
private theorem target57557 : target (flat 57557) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57558 : moveTest 57558 = true := by kernel_check_true
private theorem target57558 : target (flat 57558) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57559 : moveTest 57559 = true := by kernel_check_true
private theorem target57559 : target (flat 57559) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57560 : moveTest 57560 = true := by kernel_check_true
private theorem target57560 : target (flat 57560) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57561 : moveTest 57561 = true := by kernel_check_true
private theorem target57561 : target (flat 57561) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57562 : moveTest 57562 = true := by kernel_check_true
private theorem target57562 : target (flat 57562) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57563 : moveTest 57563 = true := by kernel_check_true
private theorem target57563 : target (flat 57563) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57564 : moveTest 57564 = true := by kernel_check_true
private theorem target57564 : target (flat 57564) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57565 : moveTest 57565 = true := by kernel_check_true
private theorem target57565 : target (flat 57565) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57566 : moveTest 57566 = true := by kernel_check_true
private theorem target57566 : target (flat 57566) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57567 : moveTest 57567 = true := by kernel_check_true
private theorem target57567 : target (flat 57567) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57568 : moveTest 57568 = true := by kernel_check_true
private theorem target57568 : target (flat 57568) = 19033 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 57553 ≤ a) (hi : a < 57569) :
    CheckedAddress a := by
  have choice : a = 57553 ∨ a = 57554 ∨ a = 57555 ∨ a = 57556 ∨ a = 57557 ∨ a = 57558 ∨ a = 57559 ∨ a = 57560 ∨ a = 57561 ∨ a = 57562 ∨ a = 57563 ∨ a = 57564 ∨ a = 57565 ∨ a = 57566 ∨ a = 57567 ∨ a = 57568 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57553]
    exact ⟨move57553, price19073⟩
  · unfold CheckedAddress
    rw [target57554]
    exact ⟨move57554, price19073⟩
  · unfold CheckedAddress
    rw [target57555]
    exact ⟨move57555, price19075⟩
  · unfold CheckedAddress
    rw [target57556]
    exact ⟨move57556, price19075⟩
  · unfold CheckedAddress
    rw [target57557]
    exact ⟨move57557, price19056⟩
  · unfold CheckedAddress
    rw [target57558]
    exact ⟨move57558, price19056⟩
  · unfold CheckedAddress
    rw [target57559]
    exact ⟨move57559, price19079⟩
  · unfold CheckedAddress
    rw [target57560]
    exact ⟨move57560, price19079⟩
  · unfold CheckedAddress
    rw [target57561]
    exact ⟨move57561, price19077⟩
  · unfold CheckedAddress
    rw [target57562]
    exact ⟨move57562, price19077⟩
  · unfold CheckedAddress
    rw [target57563]
    exact ⟨move57563, price19035⟩
  · unfold CheckedAddress
    rw [target57564]
    exact ⟨move57564, price19035⟩
  · unfold CheckedAddress
    rw [target57565]
    exact ⟨move57565, price19033⟩
  · unfold CheckedAddress
    rw [target57566]
    exact ⟨move57566, price19043⟩
  · unfold CheckedAddress
    rw [target57567]
    exact ⟨move57567, price19068⟩
  · unfold CheckedAddress
    rw [target57568]
    exact ⟨move57568, price19033⟩

end Levine.RankThreeLowCharts.Chart286
