import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87105 : moveTest 87105 = true := by kernel_check_true
private theorem target87105 : target (flat 87105) = 35386 := of_decide_eq_true (by kernel_check_true)

private theorem move87106 : moveTest 87106 = true := by kernel_check_true
private theorem target87106 : target (flat 87106) = 35421 := of_decide_eq_true (by kernel_check_true)

private theorem move87107 : moveTest 87107 = true := by kernel_check_true
private theorem target87107 : target (flat 87107) = 35381 := of_decide_eq_true (by kernel_check_true)

private theorem move87108 : moveTest 87108 = true := by kernel_check_true
private theorem target87108 : target (flat 87108) = 35374 := of_decide_eq_true (by kernel_check_true)

private theorem move87109 : moveTest 87109 = true := by kernel_check_true
private theorem target87109 : target (flat 87109) = 35409 := of_decide_eq_true (by kernel_check_true)

private theorem move87110 : moveTest 87110 = true := by kernel_check_true
private theorem target87110 : target (flat 87110) = 35352 := of_decide_eq_true (by kernel_check_true)

private theorem move87111 : moveTest 87111 = true := by kernel_check_true
private theorem target87111 : target (flat 87111) = 35419 := of_decide_eq_true (by kernel_check_true)

private theorem move87112 : moveTest 87112 = true := by kernel_check_true
private theorem target87112 : target (flat 87112) = 35370 := of_decide_eq_true (by kernel_check_true)

private theorem move87113 : moveTest 87113 = true := by kernel_check_true
private theorem target87113 : target (flat 87113) = 35416 := of_decide_eq_true (by kernel_check_true)

private theorem move87114 : moveTest 87114 = true := by kernel_check_true
private theorem target87114 : target (flat 87114) = 35359 := of_decide_eq_true (by kernel_check_true)

private theorem move87115 : moveTest 87115 = true := by kernel_check_true
private theorem target87115 : target (flat 87115) = 35406 := of_decide_eq_true (by kernel_check_true)

private theorem move87116 : moveTest 87116 = true := by kernel_check_true
private theorem target87116 : target (flat 87116) = 35350 := of_decide_eq_true (by kernel_check_true)

private theorem move87117 : moveTest 87117 = true := by kernel_check_true
private theorem target87117 : target (flat 87117) = 35414 := of_decide_eq_true (by kernel_check_true)

private theorem move87118 : moveTest 87118 = true := by kernel_check_true
private theorem target87118 : target (flat 87118) = 35407 := of_decide_eq_true (by kernel_check_true)

private theorem move87119 : moveTest 87119 = true := by kernel_check_true
private theorem target87119 : target (flat 87119) = 35357 := of_decide_eq_true (by kernel_check_true)

private theorem move87120 : moveTest 87120 = true := by kernel_check_true
private theorem target87120 : target (flat 87120) = 35383 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 87105 ≤ a) (hi : a < 87121) :
    CheckedAddress a := by
  have choice : a = 87105 ∨ a = 87106 ∨ a = 87107 ∨ a = 87108 ∨ a = 87109 ∨ a = 87110 ∨ a = 87111 ∨ a = 87112 ∨ a = 87113 ∨ a = 87114 ∨ a = 87115 ∨ a = 87116 ∨ a = 87117 ∨ a = 87118 ∨ a = 87119 ∨ a = 87120 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87105]
    exact ⟨move87105, price35386⟩
  · unfold CheckedAddress
    rw [target87106]
    exact ⟨move87106, price35421⟩
  · unfold CheckedAddress
    rw [target87107]
    exact ⟨move87107, price35381⟩
  · unfold CheckedAddress
    rw [target87108]
    exact ⟨move87108, price35374⟩
  · unfold CheckedAddress
    rw [target87109]
    exact ⟨move87109, price35409⟩
  · unfold CheckedAddress
    rw [target87110]
    exact ⟨move87110, price35352⟩
  · unfold CheckedAddress
    rw [target87111]
    exact ⟨move87111, price35419⟩
  · unfold CheckedAddress
    rw [target87112]
    exact ⟨move87112, price35370⟩
  · unfold CheckedAddress
    rw [target87113]
    exact ⟨move87113, price35416⟩
  · unfold CheckedAddress
    rw [target87114]
    exact ⟨move87114, price35359⟩
  · unfold CheckedAddress
    rw [target87115]
    exact ⟨move87115, price35406⟩
  · unfold CheckedAddress
    rw [target87116]
    exact ⟨move87116, price35350⟩
  · unfold CheckedAddress
    rw [target87117]
    exact ⟨move87117, price35414⟩
  · unfold CheckedAddress
    rw [target87118]
    exact ⟨move87118, price35407⟩
  · unfold CheckedAddress
    rw [target87119]
    exact ⟨move87119, price35357⟩
  · unfold CheckedAddress
    rw [target87120]
    exact ⟨move87120, price35383⟩

end Levine.RankThreeLowCharts.Chart624
