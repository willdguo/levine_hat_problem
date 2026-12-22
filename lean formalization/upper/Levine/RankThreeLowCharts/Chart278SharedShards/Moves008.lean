import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56831 : moveTest 56831 = true := by kernel_check_true
private theorem target56831 : target (flat 56831) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56832 : moveTest 56832 = true := by kernel_check_true
private theorem target56832 : target (flat 56832) = 18826 := of_decide_eq_true (by kernel_check_true)

private theorem move56833 : moveTest 56833 = true := by kernel_check_true
private theorem target56833 : target (flat 56833) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56834 : moveTest 56834 = true := by kernel_check_true
private theorem target56834 : target (flat 56834) = 18829 := of_decide_eq_true (by kernel_check_true)

private theorem move56835 : moveTest 56835 = true := by kernel_check_true
private theorem target56835 : target (flat 56835) = 18825 := of_decide_eq_true (by kernel_check_true)

private theorem move56836 : moveTest 56836 = true := by kernel_check_true
private theorem target56836 : target (flat 56836) = 18827 := of_decide_eq_true (by kernel_check_true)

private theorem move56837 : moveTest 56837 = true := by kernel_check_true
private theorem target56837 : target (flat 56837) = 18849 := of_decide_eq_true (by kernel_check_true)

private theorem move56838 : moveTest 56838 = true := by kernel_check_true
private theorem target56838 : target (flat 56838) = 18845 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 56831 ≤ a) (hi : a < 56839) :
    CheckedAddress a := by
  have choice : a = 56831 ∨ a = 56832 ∨ a = 56833 ∨ a = 56834 ∨ a = 56835 ∨ a = 56836 ∨ a = 56837 ∨ a = 56838 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56831]
    exact ⟨move56831, price18843⟩
  · unfold CheckedAddress
    rw [target56832]
    exact ⟨move56832, price18826⟩
  · unfold CheckedAddress
    rw [target56833]
    exact ⟨move56833, price18848⟩
  · unfold CheckedAddress
    rw [target56834]
    exact ⟨move56834, price18829⟩
  · unfold CheckedAddress
    rw [target56835]
    exact ⟨move56835, price18825⟩
  · unfold CheckedAddress
    rw [target56836]
    exact ⟨move56836, price18827⟩
  · unfold CheckedAddress
    rw [target56837]
    exact ⟨move56837, price18849⟩
  · unfold CheckedAddress
    rw [target56838]
    exact ⟨move56838, price18845⟩

end Levine.RankThreeLowCharts.Chart278
