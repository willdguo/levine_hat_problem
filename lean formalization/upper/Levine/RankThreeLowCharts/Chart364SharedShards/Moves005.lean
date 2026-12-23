import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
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

private theorem move62605 : moveTest 62605 = true := by kernel_check_true
private theorem target62605 : target (flat 62605) = 21231 := of_decide_eq_true (by kernel_check_true)

private theorem move62606 : moveTest 62606 = true := by kernel_check_true
private theorem target62606 : target (flat 62606) = 21201 := of_decide_eq_true (by kernel_check_true)

private theorem move62607 : moveTest 62607 = true := by kernel_check_true
private theorem target62607 : target (flat 62607) = 21211 := of_decide_eq_true (by kernel_check_true)

private theorem move62608 : moveTest 62608 = true := by kernel_check_true
private theorem target62608 : target (flat 62608) = 21232 := of_decide_eq_true (by kernel_check_true)

private theorem move62609 : moveTest 62609 = true := by kernel_check_true
private theorem target62609 : target (flat 62609) = 21189 := of_decide_eq_true (by kernel_check_true)

private theorem move62610 : moveTest 62610 = true := by kernel_check_true
private theorem target62610 : target (flat 62610) = 21246 := of_decide_eq_true (by kernel_check_true)

private theorem move62611 : moveTest 62611 = true := by kernel_check_true
private theorem target62611 : target (flat 62611) = 21242 := of_decide_eq_true (by kernel_check_true)

private theorem move62612 : moveTest 62612 = true := by kernel_check_true
private theorem target62612 : target (flat 62612) = 21194 := of_decide_eq_true (by kernel_check_true)

private theorem move62613 : moveTest 62613 = true := by kernel_check_true
private theorem target62613 : target (flat 62613) = 21220 := of_decide_eq_true (by kernel_check_true)

private theorem move62614 : moveTest 62614 = true := by kernel_check_true
private theorem target62614 : target (flat 62614) = 21191 := of_decide_eq_true (by kernel_check_true)

private theorem move62615 : moveTest 62615 = true := by kernel_check_true
private theorem target62615 : target (flat 62615) = 21248 := of_decide_eq_true (by kernel_check_true)

private theorem move62616 : moveTest 62616 = true := by kernel_check_true
private theorem target62616 : target (flat 62616) = 21204 := of_decide_eq_true (by kernel_check_true)

private theorem move62617 : moveTest 62617 = true := by kernel_check_true
private theorem target62617 : target (flat 62617) = 21216 := of_decide_eq_true (by kernel_check_true)

private theorem move62618 : moveTest 62618 = true := by kernel_check_true
private theorem target62618 : target (flat 62618) = 21233 := of_decide_eq_true (by kernel_check_true)

private theorem move62619 : moveTest 62619 = true := by kernel_check_true
private theorem target62619 : target (flat 62619) = 21237 := of_decide_eq_true (by kernel_check_true)

private theorem move62620 : moveTest 62620 = true := by kernel_check_true
private theorem target62620 : target (flat 62620) = 21230 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 62605 ≤ a) (hi : a < 62621) :
    CheckedAddress a := by
  have choice : a = 62605 ∨ a = 62606 ∨ a = 62607 ∨ a = 62608 ∨ a = 62609 ∨ a = 62610 ∨ a = 62611 ∨ a = 62612 ∨ a = 62613 ∨ a = 62614 ∨ a = 62615 ∨ a = 62616 ∨ a = 62617 ∨ a = 62618 ∨ a = 62619 ∨ a = 62620 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62605]
    exact ⟨move62605, price21231⟩
  · unfold CheckedAddress
    rw [target62606]
    exact ⟨move62606, price21201⟩
  · unfold CheckedAddress
    rw [target62607]
    exact ⟨move62607, price21211⟩
  · unfold CheckedAddress
    rw [target62608]
    exact ⟨move62608, price21232⟩
  · unfold CheckedAddress
    rw [target62609]
    exact ⟨move62609, price21189⟩
  · unfold CheckedAddress
    rw [target62610]
    exact ⟨move62610, price21246⟩
  · unfold CheckedAddress
    rw [target62611]
    exact ⟨move62611, price21242⟩
  · unfold CheckedAddress
    rw [target62612]
    exact ⟨move62612, price21194⟩
  · unfold CheckedAddress
    rw [target62613]
    exact ⟨move62613, price21220⟩
  · unfold CheckedAddress
    rw [target62614]
    exact ⟨move62614, price21191⟩
  · unfold CheckedAddress
    rw [target62615]
    exact ⟨move62615, price21248⟩
  · unfold CheckedAddress
    rw [target62616]
    exact ⟨move62616, price21204⟩
  · unfold CheckedAddress
    rw [target62617]
    exact ⟨move62617, price21216⟩
  · unfold CheckedAddress
    rw [target62618]
    exact ⟨move62618, price21233⟩
  · unfold CheckedAddress
    rw [target62619]
    exact ⟨move62619, price21237⟩
  · unfold CheckedAddress
    rw [target62620]
    exact ⟨move62620, price21230⟩

end Levine.RankThreeLowCharts.Chart364
