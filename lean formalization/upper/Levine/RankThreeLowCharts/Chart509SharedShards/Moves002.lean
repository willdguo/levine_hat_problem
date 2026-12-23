import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80248 : moveTest 80248 = true := by kernel_check_true
private theorem target80248 : target (flat 80248) = 30765 := of_decide_eq_true (by kernel_check_true)

private theorem move80249 : moveTest 80249 = true := by kernel_check_true
private theorem target80249 : target (flat 80249) = 30751 := of_decide_eq_true (by kernel_check_true)

private theorem move80250 : moveTest 80250 = true := by kernel_check_true
private theorem target80250 : target (flat 80250) = 30751 := of_decide_eq_true (by kernel_check_true)

private theorem move80251 : moveTest 80251 = true := by kernel_check_true
private theorem target80251 : target (flat 80251) = 30765 := of_decide_eq_true (by kernel_check_true)

private theorem move80252 : moveTest 80252 = true := by kernel_check_true
private theorem target80252 : target (flat 80252) = 30766 := of_decide_eq_true (by kernel_check_true)

private theorem move80253 : moveTest 80253 = true := by kernel_check_true
private theorem target80253 : target (flat 80253) = 30752 := of_decide_eq_true (by kernel_check_true)

private theorem move80254 : moveTest 80254 = true := by kernel_check_true
private theorem target80254 : target (flat 80254) = 30752 := of_decide_eq_true (by kernel_check_true)

private theorem move80255 : moveTest 80255 = true := by kernel_check_true
private theorem target80255 : target (flat 80255) = 30766 := of_decide_eq_true (by kernel_check_true)

private theorem move80256 : moveTest 80256 = true := by kernel_check_true
private theorem target80256 : target (flat 80256) = 30733 := of_decide_eq_true (by kernel_check_true)

private theorem move80257 : moveTest 80257 = true := by kernel_check_true
private theorem target80257 : target (flat 80257) = 30770 := of_decide_eq_true (by kernel_check_true)

private theorem move80258 : moveTest 80258 = true := by kernel_check_true
private theorem target80258 : target (flat 80258) = 30767 := of_decide_eq_true (by kernel_check_true)

private theorem move80259 : moveTest 80259 = true := by kernel_check_true
private theorem target80259 : target (flat 80259) = 30731 := of_decide_eq_true (by kernel_check_true)

private theorem move80260 : moveTest 80260 = true := by kernel_check_true
private theorem target80260 : target (flat 80260) = 30753 := of_decide_eq_true (by kernel_check_true)

private theorem move80261 : moveTest 80261 = true := by kernel_check_true
private theorem target80261 : target (flat 80261) = 30731 := of_decide_eq_true (by kernel_check_true)

private theorem move80262 : moveTest 80262 = true := by kernel_check_true
private theorem target80262 : target (flat 80262) = 30733 := of_decide_eq_true (by kernel_check_true)

private theorem move80263 : moveTest 80263 = true := by kernel_check_true
private theorem target80263 : target (flat 80263) = 30770 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 80248 ≤ a) (hi : a < 80264) :
    CheckedAddress a := by
  have choice : a = 80248 ∨ a = 80249 ∨ a = 80250 ∨ a = 80251 ∨ a = 80252 ∨ a = 80253 ∨ a = 80254 ∨ a = 80255 ∨ a = 80256 ∨ a = 80257 ∨ a = 80258 ∨ a = 80259 ∨ a = 80260 ∨ a = 80261 ∨ a = 80262 ∨ a = 80263 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80248]
    exact ⟨move80248, price30765⟩
  · unfold CheckedAddress
    rw [target80249]
    exact ⟨move80249, price30751⟩
  · unfold CheckedAddress
    rw [target80250]
    exact ⟨move80250, price30751⟩
  · unfold CheckedAddress
    rw [target80251]
    exact ⟨move80251, price30765⟩
  · unfold CheckedAddress
    rw [target80252]
    exact ⟨move80252, price30766⟩
  · unfold CheckedAddress
    rw [target80253]
    exact ⟨move80253, price30752⟩
  · unfold CheckedAddress
    rw [target80254]
    exact ⟨move80254, price30752⟩
  · unfold CheckedAddress
    rw [target80255]
    exact ⟨move80255, price30766⟩
  · unfold CheckedAddress
    rw [target80256]
    exact ⟨move80256, price30733⟩
  · unfold CheckedAddress
    rw [target80257]
    exact ⟨move80257, price30770⟩
  · unfold CheckedAddress
    rw [target80258]
    exact ⟨move80258, price30767⟩
  · unfold CheckedAddress
    rw [target80259]
    exact ⟨move80259, price30731⟩
  · unfold CheckedAddress
    rw [target80260]
    exact ⟨move80260, price30753⟩
  · unfold CheckedAddress
    rw [target80261]
    exact ⟨move80261, price30731⟩
  · unfold CheckedAddress
    rw [target80262]
    exact ⟨move80262, price30733⟩
  · unfold CheckedAddress
    rw [target80263]
    exact ⟨move80263, price30770⟩

end Levine.RankThreeLowCharts.Chart509
