import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89711 : moveTest 89711 = true := by kernel_check_true
private theorem target89711 : target (flat 89711) = 36717 := of_decide_eq_true (by kernel_check_true)

private theorem move89712 : moveTest 89712 = true := by kernel_check_true
private theorem target89712 : target (flat 89712) = 36710 := of_decide_eq_true (by kernel_check_true)

private theorem move89713 : moveTest 89713 = true := by kernel_check_true
private theorem target89713 : target (flat 89713) = 36746 := of_decide_eq_true (by kernel_check_true)

private theorem move89714 : moveTest 89714 = true := by kernel_check_true
private theorem target89714 : target (flat 89714) = 36711 := of_decide_eq_true (by kernel_check_true)

private theorem move89715 : moveTest 89715 = true := by kernel_check_true
private theorem target89715 : target (flat 89715) = 36743 := of_decide_eq_true (by kernel_check_true)

private theorem move89716 : moveTest 89716 = true := by kernel_check_true
private theorem target89716 : target (flat 89716) = 36709 := of_decide_eq_true (by kernel_check_true)

private theorem move89717 : moveTest 89717 = true := by kernel_check_true
private theorem target89717 : target (flat 89717) = 36742 := of_decide_eq_true (by kernel_check_true)

private theorem move89718 : moveTest 89718 = true := by kernel_check_true
private theorem target89718 : target (flat 89718) = 36708 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 89711 ≤ a) (hi : a < 89719) :
    CheckedAddress a := by
  have choice : a = 89711 ∨ a = 89712 ∨ a = 89713 ∨ a = 89714 ∨ a = 89715 ∨ a = 89716 ∨ a = 89717 ∨ a = 89718 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89711]
    exact ⟨move89711, price36717⟩
  · unfold CheckedAddress
    rw [target89712]
    exact ⟨move89712, price36710⟩
  · unfold CheckedAddress
    rw [target89713]
    exact ⟨move89713, price36746⟩
  · unfold CheckedAddress
    rw [target89714]
    exact ⟨move89714, price36711⟩
  · unfold CheckedAddress
    rw [target89715]
    exact ⟨move89715, price36743⟩
  · unfold CheckedAddress
    rw [target89716]
    exact ⟨move89716, price36709⟩
  · unfold CheckedAddress
    rw [target89717]
    exact ⟨move89717, price36742⟩
  · unfold CheckedAddress
    rw [target89718]
    exact ⟨move89718, price36708⟩

end Levine.RankThreeLowCharts.Chart664
