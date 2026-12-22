import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110408 : moveTest 110408 = true := by kernel_check_true
private theorem target110408 : target (flat 110408) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110409 : moveTest 110409 = true := by kernel_check_true
private theorem target110409 : target (flat 110409) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110410 : moveTest 110410 = true := by kernel_check_true
private theorem target110410 : target (flat 110410) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110411 : moveTest 110411 = true := by kernel_check_true
private theorem target110411 : target (flat 110411) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110412 : moveTest 110412 = true := by kernel_check_true
private theorem target110412 : target (flat 110412) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110413 : moveTest 110413 = true := by kernel_check_true
private theorem target110413 : target (flat 110413) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110414 : moveTest 110414 = true := by kernel_check_true
private theorem target110414 : target (flat 110414) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110415 : moveTest 110415 = true := by kernel_check_true
private theorem target110415 : target (flat 110415) = 46707 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 110408 ≤ a) (hi : a < 110416) :
    CheckedAddress a := by
  have choice : a = 110408 ∨ a = 110409 ∨ a = 110410 ∨ a = 110411 ∨ a = 110412 ∨ a = 110413 ∨ a = 110414 ∨ a = 110415 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110408]
    exact ⟨move110408, price46709⟩
  · unfold CheckedAddress
    rw [target110409]
    exact ⟨move110409, price46708⟩
  · unfold CheckedAddress
    rw [target110410]
    exact ⟨move110410, price46708⟩
  · unfold CheckedAddress
    rw [target110411]
    exact ⟨move110411, price46708⟩
  · unfold CheckedAddress
    rw [target110412]
    exact ⟨move110412, price46711⟩
  · unfold CheckedAddress
    rw [target110413]
    exact ⟨move110413, price46711⟩
  · unfold CheckedAddress
    rw [target110414]
    exact ⟨move110414, price46719⟩
  · unfold CheckedAddress
    rw [target110415]
    exact ⟨move110415, price46707⟩

end Levine.RankThreeLowCharts.Chart1183
