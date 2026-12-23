import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62653 : moveTest 62653 = true := by kernel_check_true
private theorem target62653 : target (flat 62653) = 21210 := of_decide_eq_true (by kernel_check_true)

private theorem move62654 : moveTest 62654 = true := by kernel_check_true
private theorem target62654 : target (flat 62654) = 21222 := of_decide_eq_true (by kernel_check_true)

private theorem move62655 : moveTest 62655 = true := by kernel_check_true
private theorem target62655 : target (flat 62655) = 21225 := of_decide_eq_true (by kernel_check_true)

private theorem move62656 : moveTest 62656 = true := by kernel_check_true
private theorem target62656 : target (flat 62656) = 21227 := of_decide_eq_true (by kernel_check_true)

private theorem move62657 : moveTest 62657 = true := by kernel_check_true
private theorem target62657 : target (flat 62657) = 21190 := of_decide_eq_true (by kernel_check_true)

private theorem move62658 : moveTest 62658 = true := by kernel_check_true
private theorem target62658 : target (flat 62658) = 21197 := of_decide_eq_true (by kernel_check_true)

private theorem move62659 : moveTest 62659 = true := by kernel_check_true
private theorem target62659 : target (flat 62659) = 21190 := of_decide_eq_true (by kernel_check_true)

private theorem move62660 : moveTest 62660 = true := by kernel_check_true
private theorem target62660 : target (flat 62660) = 21224 := of_decide_eq_true (by kernel_check_true)

private theorem move62661 : moveTest 62661 = true := by kernel_check_true
private theorem target62661 : target (flat 62661) = 21213 := of_decide_eq_true (by kernel_check_true)

private theorem move62662 : moveTest 62662 = true := by kernel_check_true
private theorem target62662 : target (flat 62662) = 21215 := of_decide_eq_true (by kernel_check_true)

private theorem move62663 : moveTest 62663 = true := by kernel_check_true
private theorem target62663 : target (flat 62663) = 21243 := of_decide_eq_true (by kernel_check_true)

private theorem move62664 : moveTest 62664 = true := by kernel_check_true
private theorem target62664 : target (flat 62664) = 21245 := of_decide_eq_true (by kernel_check_true)

private theorem move62665 : moveTest 62665 = true := by kernel_check_true
private theorem target62665 : target (flat 62665) = 21247 := of_decide_eq_true (by kernel_check_true)

private theorem move62666 : moveTest 62666 = true := by kernel_check_true
private theorem target62666 : target (flat 62666) = 21244 := of_decide_eq_true (by kernel_check_true)

private theorem move62667 : moveTest 62667 = true := by kernel_check_true
private theorem target62667 : target (flat 62667) = 21245 := of_decide_eq_true (by kernel_check_true)

private theorem move62668 : moveTest 62668 = true := by kernel_check_true
private theorem target62668 : target (flat 62668) = 21247 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 62653 ≤ a) (hi : a < 62669) :
    CheckedAddress a := by
  have choice : a = 62653 ∨ a = 62654 ∨ a = 62655 ∨ a = 62656 ∨ a = 62657 ∨ a = 62658 ∨ a = 62659 ∨ a = 62660 ∨ a = 62661 ∨ a = 62662 ∨ a = 62663 ∨ a = 62664 ∨ a = 62665 ∨ a = 62666 ∨ a = 62667 ∨ a = 62668 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62653]
    exact ⟨move62653, price21210⟩
  · unfold CheckedAddress
    rw [target62654]
    exact ⟨move62654, price21222⟩
  · unfold CheckedAddress
    rw [target62655]
    exact ⟨move62655, price21225⟩
  · unfold CheckedAddress
    rw [target62656]
    exact ⟨move62656, price21227⟩
  · unfold CheckedAddress
    rw [target62657]
    exact ⟨move62657, price21190⟩
  · unfold CheckedAddress
    rw [target62658]
    exact ⟨move62658, price21197⟩
  · unfold CheckedAddress
    rw [target62659]
    exact ⟨move62659, price21190⟩
  · unfold CheckedAddress
    rw [target62660]
    exact ⟨move62660, price21224⟩
  · unfold CheckedAddress
    rw [target62661]
    exact ⟨move62661, price21213⟩
  · unfold CheckedAddress
    rw [target62662]
    exact ⟨move62662, price21215⟩
  · unfold CheckedAddress
    rw [target62663]
    exact ⟨move62663, price21243⟩
  · unfold CheckedAddress
    rw [target62664]
    exact ⟨move62664, price21245⟩
  · unfold CheckedAddress
    rw [target62665]
    exact ⟨move62665, price21247⟩
  · unfold CheckedAddress
    rw [target62666]
    exact ⟨move62666, price21244⟩
  · unfold CheckedAddress
    rw [target62667]
    exact ⟨move62667, price21245⟩
  · unfold CheckedAddress
    rw [target62668]
    exact ⟨move62668, price21247⟩

end Levine.RankThreeLowCharts.Chart364
