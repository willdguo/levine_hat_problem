import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110416 : moveTest 110416 = true := by kernel_check_true
private theorem target110416 : target (flat 110416) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110417 : moveTest 110417 = true := by kernel_check_true
private theorem target110417 : target (flat 110417) = 46717 := of_decide_eq_true (by kernel_check_true)

private theorem move110418 : moveTest 110418 = true := by kernel_check_true
private theorem target110418 : target (flat 110418) = 46716 := of_decide_eq_true (by kernel_check_true)

private theorem move110419 : moveTest 110419 = true := by kernel_check_true
private theorem target110419 : target (flat 110419) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110420 : moveTest 110420 = true := by kernel_check_true
private theorem target110420 : target (flat 110420) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110421 : moveTest 110421 = true := by kernel_check_true
private theorem target110421 : target (flat 110421) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110422 : moveTest 110422 = true := by kernel_check_true
private theorem target110422 : target (flat 110422) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110423 : moveTest 110423 = true := by kernel_check_true
private theorem target110423 : target (flat 110423) = 46720 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 110416 ≤ a) (hi : a < 110424) :
    CheckedAddress a := by
  have choice : a = 110416 ∨ a = 110417 ∨ a = 110418 ∨ a = 110419 ∨ a = 110420 ∨ a = 110421 ∨ a = 110422 ∨ a = 110423 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110416]
    exact ⟨move110416, price46706⟩
  · unfold CheckedAddress
    rw [target110417]
    exact ⟨move110417, price46717⟩
  · unfold CheckedAddress
    rw [target110418]
    exact ⟨move110418, price46716⟩
  · unfold CheckedAddress
    rw [target110419]
    exact ⟨move110419, price46709⟩
  · unfold CheckedAddress
    rw [target110420]
    exact ⟨move110420, price46709⟩
  · unfold CheckedAddress
    rw [target110421]
    exact ⟨move110421, price46710⟩
  · unfold CheckedAddress
    rw [target110422]
    exact ⟨move110422, price46710⟩
  · unfold CheckedAddress
    rw [target110423]
    exact ⟨move110423, price46720⟩

end Levine.RankThreeLowCharts.Chart1183
