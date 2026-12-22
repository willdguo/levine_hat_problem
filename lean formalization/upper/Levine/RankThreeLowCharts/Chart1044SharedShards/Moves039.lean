import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107563 : moveTest 107563 = true := by kernel_check_true
private theorem target107563 : target (flat 107563) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107564 : moveTest 107564 = true := by kernel_check_true
private theorem target107564 : target (flat 107564) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107565 : moveTest 107565 = true := by kernel_check_true
private theorem target107565 : target (flat 107565) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107566 : moveTest 107566 = true := by kernel_check_true
private theorem target107566 : target (flat 107566) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107567 : moveTest 107567 = true := by kernel_check_true
private theorem target107567 : target (flat 107567) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107568 : moveTest 107568 = true := by kernel_check_true
private theorem target107568 : target (flat 107568) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107569 : moveTest 107569 = true := by kernel_check_true
private theorem target107569 : target (flat 107569) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107570 : moveTest 107570 = true := by kernel_check_true
private theorem target107570 : target (flat 107570) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves39 (a : ℕ) (lo : 107563 ≤ a) (hi : a < 107571) :
    CheckedAddress a := by
  have choice : a = 107563 ∨ a = 107564 ∨ a = 107565 ∨ a = 107566 ∨ a = 107567 ∨ a = 107568 ∨ a = 107569 ∨ a = 107570 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107563]
    exact ⟨move107563, price45380⟩
  · unfold CheckedAddress
    rw [target107564]
    exact ⟨move107564, price45384⟩
  · unfold CheckedAddress
    rw [target107565]
    exact ⟨move107565, price45384⟩
  · unfold CheckedAddress
    rw [target107566]
    exact ⟨move107566, price45382⟩
  · unfold CheckedAddress
    rw [target107567]
    exact ⟨move107567, price45385⟩
  · unfold CheckedAddress
    rw [target107568]
    exact ⟨move107568, price45383⟩
  · unfold CheckedAddress
    rw [target107569]
    exact ⟨move107569, price45386⟩
  · unfold CheckedAddress
    rw [target107570]
    exact ⟨move107570, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
