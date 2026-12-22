import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110360 : moveTest 110360 = true := by kernel_check_true
private theorem target110360 : target (flat 110360) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110361 : moveTest 110361 = true := by kernel_check_true
private theorem target110361 : target (flat 110361) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110362 : moveTest 110362 = true := by kernel_check_true
private theorem target110362 : target (flat 110362) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110363 : moveTest 110363 = true := by kernel_check_true
private theorem target110363 : target (flat 110363) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110364 : moveTest 110364 = true := by kernel_check_true
private theorem target110364 : target (flat 110364) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110365 : moveTest 110365 = true := by kernel_check_true
private theorem target110365 : target (flat 110365) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110366 : moveTest 110366 = true := by kernel_check_true
private theorem target110366 : target (flat 110366) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110367 : moveTest 110367 = true := by kernel_check_true
private theorem target110367 : target (flat 110367) = 46711 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 110360 ≤ a) (hi : a < 110368) :
    CheckedAddress a := by
  have choice : a = 110360 ∨ a = 110361 ∨ a = 110362 ∨ a = 110363 ∨ a = 110364 ∨ a = 110365 ∨ a = 110366 ∨ a = 110367 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110360]
    exact ⟨move110360, price46720⟩
  · unfold CheckedAddress
    rw [target110361]
    exact ⟨move110361, price46710⟩
  · unfold CheckedAddress
    rw [target110362]
    exact ⟨move110362, price46710⟩
  · unfold CheckedAddress
    rw [target110363]
    exact ⟨move110363, price46709⟩
  · unfold CheckedAddress
    rw [target110364]
    exact ⟨move110364, price46709⟩
  · unfold CheckedAddress
    rw [target110365]
    exact ⟨move110365, price46708⟩
  · unfold CheckedAddress
    rw [target110366]
    exact ⟨move110366, price46708⟩
  · unfold CheckedAddress
    rw [target110367]
    exact ⟨move110367, price46711⟩

end Levine.RankThreeLowCharts.Chart1183
