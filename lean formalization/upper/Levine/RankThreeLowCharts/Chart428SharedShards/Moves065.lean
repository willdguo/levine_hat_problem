import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68515 : moveTest 68515 = true := by kernel_check_true
private theorem target68515 : target (flat 68515) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68516 : moveTest 68516 = true := by kernel_check_true
private theorem target68516 : target (flat 68516) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68517 : moveTest 68517 = true := by kernel_check_true
private theorem target68517 : target (flat 68517) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68518 : moveTest 68518 = true := by kernel_check_true
private theorem target68518 : target (flat 68518) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68519 : moveTest 68519 = true := by kernel_check_true
private theorem target68519 : target (flat 68519) = 24103 := of_decide_eq_true (by kernel_check_true)

private theorem move68520 : moveTest 68520 = true := by kernel_check_true
private theorem target68520 : target (flat 68520) = 24104 := of_decide_eq_true (by kernel_check_true)

private theorem move68521 : moveTest 68521 = true := by kernel_check_true
private theorem target68521 : target (flat 68521) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68522 : moveTest 68522 = true := by kernel_check_true
private theorem target68522 : target (flat 68522) = 24102 := of_decide_eq_true (by kernel_check_true)

theorem moves65 (a : ℕ) (lo : 68515 ≤ a) (hi : a < 68523) :
    CheckedAddress a := by
  have choice : a = 68515 ∨ a = 68516 ∨ a = 68517 ∨ a = 68518 ∨ a = 68519 ∨ a = 68520 ∨ a = 68521 ∨ a = 68522 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68515]
    exact ⟨move68515, price24106⟩
  · unfold CheckedAddress
    rw [target68516]
    exact ⟨move68516, price24106⟩
  · unfold CheckedAddress
    rw [target68517]
    exact ⟨move68517, price24103⟩
  · unfold CheckedAddress
    rw [target68518]
    exact ⟨move68518, price24104⟩
  · unfold CheckedAddress
    rw [target68519]
    exact ⟨move68519, price24103⟩
  · unfold CheckedAddress
    rw [target68520]
    exact ⟨move68520, price24104⟩
  · unfold CheckedAddress
    rw [target68521]
    exact ⟨move68521, price24102⟩
  · unfold CheckedAddress
    rw [target68522]
    exact ⟨move68522, price24102⟩

end Levine.RankThreeLowCharts.Chart428
