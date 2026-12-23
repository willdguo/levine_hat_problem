import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62557 : moveTest 62557 = true := by kernel_check_true
private theorem target62557 : target (flat 62557) = 21244 := of_decide_eq_true (by kernel_check_true)

private theorem move62558 : moveTest 62558 = true := by kernel_check_true
private theorem target62558 : target (flat 62558) = 21243 := of_decide_eq_true (by kernel_check_true)

private theorem move62559 : moveTest 62559 = true := by kernel_check_true
private theorem target62559 : target (flat 62559) = 21238 := of_decide_eq_true (by kernel_check_true)

private theorem move62560 : moveTest 62560 = true := by kernel_check_true
private theorem target62560 : target (flat 62560) = 21229 := of_decide_eq_true (by kernel_check_true)

private theorem move62561 : moveTest 62561 = true := by kernel_check_true
private theorem target62561 : target (flat 62561) = 21240 := of_decide_eq_true (by kernel_check_true)

private theorem move62562 : moveTest 62562 = true := by kernel_check_true
private theorem target62562 : target (flat 62562) = 21231 := of_decide_eq_true (by kernel_check_true)

private theorem move62563 : moveTest 62563 = true := by kernel_check_true
private theorem target62563 : target (flat 62563) = 21234 := of_decide_eq_true (by kernel_check_true)

private theorem move62564 : moveTest 62564 = true := by kernel_check_true
private theorem target62564 : target (flat 62564) = 21242 := of_decide_eq_true (by kernel_check_true)

private theorem move62565 : moveTest 62565 = true := by kernel_check_true
private theorem target62565 : target (flat 62565) = 21236 := of_decide_eq_true (by kernel_check_true)

private theorem move62566 : moveTest 62566 = true := by kernel_check_true
private theorem target62566 : target (flat 62566) = 21227 := of_decide_eq_true (by kernel_check_true)

private theorem move62567 : moveTest 62567 = true := by kernel_check_true
private theorem target62567 : target (flat 62567) = 21225 := of_decide_eq_true (by kernel_check_true)

private theorem move62568 : moveTest 62568 = true := by kernel_check_true
private theorem target62568 : target (flat 62568) = 21190 := of_decide_eq_true (by kernel_check_true)

private theorem move62569 : moveTest 62569 = true := by kernel_check_true
private theorem target62569 : target (flat 62569) = 21247 := of_decide_eq_true (by kernel_check_true)

private theorem move62570 : moveTest 62570 = true := by kernel_check_true
private theorem target62570 : target (flat 62570) = 21243 := of_decide_eq_true (by kernel_check_true)

private theorem move62571 : moveTest 62571 = true := by kernel_check_true
private theorem target62571 : target (flat 62571) = 21197 := of_decide_eq_true (by kernel_check_true)

private theorem move62572 : moveTest 62572 = true := by kernel_check_true
private theorem target62572 : target (flat 62572) = 21245 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 62557 ≤ a) (hi : a < 62573) :
    CheckedAddress a := by
  have choice : a = 62557 ∨ a = 62558 ∨ a = 62559 ∨ a = 62560 ∨ a = 62561 ∨ a = 62562 ∨ a = 62563 ∨ a = 62564 ∨ a = 62565 ∨ a = 62566 ∨ a = 62567 ∨ a = 62568 ∨ a = 62569 ∨ a = 62570 ∨ a = 62571 ∨ a = 62572 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62557]
    exact ⟨move62557, price21244⟩
  · unfold CheckedAddress
    rw [target62558]
    exact ⟨move62558, price21243⟩
  · unfold CheckedAddress
    rw [target62559]
    exact ⟨move62559, price21238⟩
  · unfold CheckedAddress
    rw [target62560]
    exact ⟨move62560, price21229⟩
  · unfold CheckedAddress
    rw [target62561]
    exact ⟨move62561, price21240⟩
  · unfold CheckedAddress
    rw [target62562]
    exact ⟨move62562, price21231⟩
  · unfold CheckedAddress
    rw [target62563]
    exact ⟨move62563, price21234⟩
  · unfold CheckedAddress
    rw [target62564]
    exact ⟨move62564, price21242⟩
  · unfold CheckedAddress
    rw [target62565]
    exact ⟨move62565, price21236⟩
  · unfold CheckedAddress
    rw [target62566]
    exact ⟨move62566, price21227⟩
  · unfold CheckedAddress
    rw [target62567]
    exact ⟨move62567, price21225⟩
  · unfold CheckedAddress
    rw [target62568]
    exact ⟨move62568, price21190⟩
  · unfold CheckedAddress
    rw [target62569]
    exact ⟨move62569, price21247⟩
  · unfold CheckedAddress
    rw [target62570]
    exact ⟨move62570, price21243⟩
  · unfold CheckedAddress
    rw [target62571]
    exact ⟨move62571, price21197⟩
  · unfold CheckedAddress
    rw [target62572]
    exact ⟨move62572, price21245⟩

end Levine.RankThreeLowCharts.Chart364
