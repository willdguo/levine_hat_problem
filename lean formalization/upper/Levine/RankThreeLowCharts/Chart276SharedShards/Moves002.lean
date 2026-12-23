import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56571 : moveTest 56571 = true := by kernel_check_true
private theorem target56571 : target (flat 56571) = 18775 := of_decide_eq_true (by kernel_check_true)

private theorem move56572 : moveTest 56572 = true := by kernel_check_true
private theorem target56572 : target (flat 56572) = 18709 := of_decide_eq_true (by kernel_check_true)

private theorem move56573 : moveTest 56573 = true := by kernel_check_true
private theorem target56573 : target (flat 56573) = 18734 := of_decide_eq_true (by kernel_check_true)

private theorem move56574 : moveTest 56574 = true := by kernel_check_true
private theorem target56574 : target (flat 56574) = 18731 := of_decide_eq_true (by kernel_check_true)

private theorem move56575 : moveTest 56575 = true := by kernel_check_true
private theorem target56575 : target (flat 56575) = 18739 := of_decide_eq_true (by kernel_check_true)

private theorem move56576 : moveTest 56576 = true := by kernel_check_true
private theorem target56576 : target (flat 56576) = 18773 := of_decide_eq_true (by kernel_check_true)

private theorem move56577 : moveTest 56577 = true := by kernel_check_true
private theorem target56577 : target (flat 56577) = 18787 := of_decide_eq_true (by kernel_check_true)

private theorem move56578 : moveTest 56578 = true := by kernel_check_true
private theorem target56578 : target (flat 56578) = 18762 := of_decide_eq_true (by kernel_check_true)

private theorem move56579 : moveTest 56579 = true := by kernel_check_true
private theorem target56579 : target (flat 56579) = 18777 := of_decide_eq_true (by kernel_check_true)

private theorem move56580 : moveTest 56580 = true := by kernel_check_true
private theorem target56580 : target (flat 56580) = 18768 := of_decide_eq_true (by kernel_check_true)

private theorem move56581 : moveTest 56581 = true := by kernel_check_true
private theorem target56581 : target (flat 56581) = 18719 := of_decide_eq_true (by kernel_check_true)

private theorem move56582 : moveTest 56582 = true := by kernel_check_true
private theorem target56582 : target (flat 56582) = 18732 := of_decide_eq_true (by kernel_check_true)

private theorem move56583 : moveTest 56583 = true := by kernel_check_true
private theorem target56583 : target (flat 56583) = 18771 := of_decide_eq_true (by kernel_check_true)

private theorem move56584 : moveTest 56584 = true := by kernel_check_true
private theorem target56584 : target (flat 56584) = 18763 := of_decide_eq_true (by kernel_check_true)

private theorem move56585 : moveTest 56585 = true := by kernel_check_true
private theorem target56585 : target (flat 56585) = 18766 := of_decide_eq_true (by kernel_check_true)

private theorem move56586 : moveTest 56586 = true := by kernel_check_true
private theorem target56586 : target (flat 56586) = 18711 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 56571 ≤ a) (hi : a < 56587) :
    CheckedAddress a := by
  have choice : a = 56571 ∨ a = 56572 ∨ a = 56573 ∨ a = 56574 ∨ a = 56575 ∨ a = 56576 ∨ a = 56577 ∨ a = 56578 ∨ a = 56579 ∨ a = 56580 ∨ a = 56581 ∨ a = 56582 ∨ a = 56583 ∨ a = 56584 ∨ a = 56585 ∨ a = 56586 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56571]
    exact ⟨move56571, price18775⟩
  · unfold CheckedAddress
    rw [target56572]
    exact ⟨move56572, price18709⟩
  · unfold CheckedAddress
    rw [target56573]
    exact ⟨move56573, price18734⟩
  · unfold CheckedAddress
    rw [target56574]
    exact ⟨move56574, price18731⟩
  · unfold CheckedAddress
    rw [target56575]
    exact ⟨move56575, price18739⟩
  · unfold CheckedAddress
    rw [target56576]
    exact ⟨move56576, price18773⟩
  · unfold CheckedAddress
    rw [target56577]
    exact ⟨move56577, price18787⟩
  · unfold CheckedAddress
    rw [target56578]
    exact ⟨move56578, price18762⟩
  · unfold CheckedAddress
    rw [target56579]
    exact ⟨move56579, price18777⟩
  · unfold CheckedAddress
    rw [target56580]
    exact ⟨move56580, price18768⟩
  · unfold CheckedAddress
    rw [target56581]
    exact ⟨move56581, price18719⟩
  · unfold CheckedAddress
    rw [target56582]
    exact ⟨move56582, price18732⟩
  · unfold CheckedAddress
    rw [target56583]
    exact ⟨move56583, price18771⟩
  · unfold CheckedAddress
    rw [target56584]
    exact ⟨move56584, price18763⟩
  · unfold CheckedAddress
    rw [target56585]
    exact ⟨move56585, price18766⟩
  · unfold CheckedAddress
    rw [target56586]
    exact ⟨move56586, price18711⟩

end Levine.RankThreeLowCharts.Chart276
