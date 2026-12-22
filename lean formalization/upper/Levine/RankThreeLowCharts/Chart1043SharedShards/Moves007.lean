import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107099 : moveTest 107099 = true := by kernel_check_true
private theorem target107099 : target (flat 107099) = 45372 := of_decide_eq_true (by kernel_check_true)

private theorem move107100 : moveTest 107100 = true := by kernel_check_true
private theorem target107100 : target (flat 107100) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107101 : moveTest 107101 = true := by kernel_check_true
private theorem target107101 : target (flat 107101) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107102 : moveTest 107102 = true := by kernel_check_true
private theorem target107102 : target (flat 107102) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107103 : moveTest 107103 = true := by kernel_check_true
private theorem target107103 : target (flat 107103) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107104 : moveTest 107104 = true := by kernel_check_true
private theorem target107104 : target (flat 107104) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107105 : moveTest 107105 = true := by kernel_check_true
private theorem target107105 : target (flat 107105) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107106 : moveTest 107106 = true := by kernel_check_true
private theorem target107106 : target (flat 107106) = 45366 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 107099 ≤ a) (hi : a < 107107) :
    CheckedAddress a := by
  have choice : a = 107099 ∨ a = 107100 ∨ a = 107101 ∨ a = 107102 ∨ a = 107103 ∨ a = 107104 ∨ a = 107105 ∨ a = 107106 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107099]
    exact ⟨move107099, price45372⟩
  · unfold CheckedAddress
    rw [target107100]
    exact ⟨move107100, price45368⟩
  · unfold CheckedAddress
    rw [target107101]
    exact ⟨move107101, price45363⟩
  · unfold CheckedAddress
    rw [target107102]
    exact ⟨move107102, price45370⟩
  · unfold CheckedAddress
    rw [target107103]
    exact ⟨move107103, price45366⟩
  · unfold CheckedAddress
    rw [target107104]
    exact ⟨move107104, price45364⟩
  · unfold CheckedAddress
    rw [target107105]
    exact ⟨move107105, price45363⟩
  · unfold CheckedAddress
    rw [target107106]
    exact ⟨move107106, price45366⟩

end Levine.RankThreeLowCharts.Chart1043
