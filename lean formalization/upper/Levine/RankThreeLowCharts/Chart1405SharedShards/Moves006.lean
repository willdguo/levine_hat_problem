import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114163 : moveTest 114163 = true := by kernel_check_true
private theorem target114163 : target (flat 114163) = 49805 := of_decide_eq_true (by kernel_check_true)

private theorem move114164 : moveTest 114164 = true := by kernel_check_true
private theorem target114164 : target (flat 114164) = 49775 := of_decide_eq_true (by kernel_check_true)

private theorem move114165 : moveTest 114165 = true := by kernel_check_true
private theorem target114165 : target (flat 114165) = 49780 := of_decide_eq_true (by kernel_check_true)

private theorem move114166 : moveTest 114166 = true := by kernel_check_true
private theorem target114166 : target (flat 114166) = 49782 := of_decide_eq_true (by kernel_check_true)

private theorem move114167 : moveTest 114167 = true := by kernel_check_true
private theorem target114167 : target (flat 114167) = 49774 := of_decide_eq_true (by kernel_check_true)

private theorem move114168 : moveTest 114168 = true := by kernel_check_true
private theorem target114168 : target (flat 114168) = 49773 := of_decide_eq_true (by kernel_check_true)

private theorem move114169 : moveTest 114169 = true := by kernel_check_true
private theorem target114169 : target (flat 114169) = 49779 := of_decide_eq_true (by kernel_check_true)

private theorem move114170 : moveTest 114170 = true := by kernel_check_true
private theorem target114170 : target (flat 114170) = 49784 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 114163 ≤ a) (hi : a < 114171) :
    CheckedAddress a := by
  have choice : a = 114163 ∨ a = 114164 ∨ a = 114165 ∨ a = 114166 ∨ a = 114167 ∨ a = 114168 ∨ a = 114169 ∨ a = 114170 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114163]
    exact ⟨move114163, price49805⟩
  · unfold CheckedAddress
    rw [target114164]
    exact ⟨move114164, price49775⟩
  · unfold CheckedAddress
    rw [target114165]
    exact ⟨move114165, price49780⟩
  · unfold CheckedAddress
    rw [target114166]
    exact ⟨move114166, price49782⟩
  · unfold CheckedAddress
    rw [target114167]
    exact ⟨move114167, price49774⟩
  · unfold CheckedAddress
    rw [target114168]
    exact ⟨move114168, price49773⟩
  · unfold CheckedAddress
    rw [target114169]
    exact ⟨move114169, price49779⟩
  · unfold CheckedAddress
    rw [target114170]
    exact ⟨move114170, price49784⟩

end Levine.RankThreeLowCharts.Chart1405
