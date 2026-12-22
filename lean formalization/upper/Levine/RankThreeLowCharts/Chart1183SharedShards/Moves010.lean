import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110384 : moveTest 110384 = true := by kernel_check_true
private theorem target110384 : target (flat 110384) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110385 : moveTest 110385 = true := by kernel_check_true
private theorem target110385 : target (flat 110385) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110386 : moveTest 110386 = true := by kernel_check_true
private theorem target110386 : target (flat 110386) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110387 : moveTest 110387 = true := by kernel_check_true
private theorem target110387 : target (flat 110387) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110388 : moveTest 110388 = true := by kernel_check_true
private theorem target110388 : target (flat 110388) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110389 : moveTest 110389 = true := by kernel_check_true
private theorem target110389 : target (flat 110389) = 46716 := of_decide_eq_true (by kernel_check_true)

private theorem move110390 : moveTest 110390 = true := by kernel_check_true
private theorem target110390 : target (flat 110390) = 46717 := of_decide_eq_true (by kernel_check_true)

private theorem move110391 : moveTest 110391 = true := by kernel_check_true
private theorem target110391 : target (flat 110391) = 46710 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 110384 ≤ a) (hi : a < 110392) :
    CheckedAddress a := by
  have choice : a = 110384 ∨ a = 110385 ∨ a = 110386 ∨ a = 110387 ∨ a = 110388 ∨ a = 110389 ∨ a = 110390 ∨ a = 110391 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110384]
    exact ⟨move110384, price46708⟩
  · unfold CheckedAddress
    rw [target110385]
    exact ⟨move110385, price46708⟩
  · unfold CheckedAddress
    rw [target110386]
    exact ⟨move110386, price46719⟩
  · unfold CheckedAddress
    rw [target110387]
    exact ⟨move110387, price46706⟩
  · unfold CheckedAddress
    rw [target110388]
    exact ⟨move110388, price46707⟩
  · unfold CheckedAddress
    rw [target110389]
    exact ⟨move110389, price46716⟩
  · unfold CheckedAddress
    rw [target110390]
    exact ⟨move110390, price46717⟩
  · unfold CheckedAddress
    rw [target110391]
    exact ⟨move110391, price46710⟩

end Levine.RankThreeLowCharts.Chart1183
