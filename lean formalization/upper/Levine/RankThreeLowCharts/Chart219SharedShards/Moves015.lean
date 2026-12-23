import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45513 : moveTest 45513 = true := by kernel_check_true
private theorem target45513 : target (flat 45513) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45514 : moveTest 45514 = true := by kernel_check_true
private theorem target45514 : target (flat 45514) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45515 : moveTest 45515 = true := by kernel_check_true
private theorem target45515 : target (flat 45515) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45516 : moveTest 45516 = true := by kernel_check_true
private theorem target45516 : target (flat 45516) = 16618 := of_decide_eq_true (by kernel_check_true)

private theorem move45517 : moveTest 45517 = true := by kernel_check_true
private theorem target45517 : target (flat 45517) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45518 : moveTest 45518 = true := by kernel_check_true
private theorem target45518 : target (flat 45518) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45519 : moveTest 45519 = true := by kernel_check_true
private theorem target45519 : target (flat 45519) = 16628 := of_decide_eq_true (by kernel_check_true)

private theorem move45520 : moveTest 45520 = true := by kernel_check_true
private theorem target45520 : target (flat 45520) = 16628 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 45513 ≤ a) (hi : a < 45521) :
    CheckedAddress a := by
  have choice : a = 45513 ∨ a = 45514 ∨ a = 45515 ∨ a = 45516 ∨ a = 45517 ∨ a = 45518 ∨ a = 45519 ∨ a = 45520 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45513]
    exact ⟨move45513, price16641⟩
  · unfold CheckedAddress
    rw [target45514]
    exact ⟨move45514, price16641⟩
  · unfold CheckedAddress
    rw [target45515]
    exact ⟨move45515, price16618⟩
  · unfold CheckedAddress
    rw [target45516]
    exact ⟨move45516, price16618⟩
  · unfold CheckedAddress
    rw [target45517]
    exact ⟨move45517, price16628⟩
  · unfold CheckedAddress
    rw [target45518]
    exact ⟨move45518, price16628⟩
  · unfold CheckedAddress
    rw [target45519]
    exact ⟨move45519, price16628⟩
  · unfold CheckedAddress
    rw [target45520]
    exact ⟨move45520, price16628⟩

end Levine.RankThreeLowCharts.Chart219
