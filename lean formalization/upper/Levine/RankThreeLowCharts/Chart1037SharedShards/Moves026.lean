import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106815 : moveTest 106815 = true := by kernel_check_true
private theorem target106815 : target (flat 106815) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106816 : moveTest 106816 = true := by kernel_check_true
private theorem target106816 : target (flat 106816) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106817 : moveTest 106817 = true := by kernel_check_true
private theorem target106817 : target (flat 106817) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106818 : moveTest 106818 = true := by kernel_check_true
private theorem target106818 : target (flat 106818) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106819 : moveTest 106819 = true := by kernel_check_true
private theorem target106819 : target (flat 106819) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106820 : moveTest 106820 = true := by kernel_check_true
private theorem target106820 : target (flat 106820) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106821 : moveTest 106821 = true := by kernel_check_true
private theorem target106821 : target (flat 106821) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106822 : moveTest 106822 = true := by kernel_check_true
private theorem target106822 : target (flat 106822) = 45340 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 106815 ≤ a) (hi : a < 106823) :
    CheckedAddress a := by
  have choice : a = 106815 ∨ a = 106816 ∨ a = 106817 ∨ a = 106818 ∨ a = 106819 ∨ a = 106820 ∨ a = 106821 ∨ a = 106822 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106815]
    exact ⟨move106815, price45343⟩
  · unfold CheckedAddress
    rw [target106816]
    exact ⟨move106816, price45347⟩
  · unfold CheckedAddress
    rw [target106817]
    exact ⟨move106817, price45332⟩
  · unfold CheckedAddress
    rw [target106818]
    exact ⟨move106818, price45327⟩
  · unfold CheckedAddress
    rw [target106819]
    exact ⟨move106819, price45346⟩
  · unfold CheckedAddress
    rw [target106820]
    exact ⟨move106820, price45344⟩
  · unfold CheckedAddress
    rw [target106821]
    exact ⟨move106821, price45351⟩
  · unfold CheckedAddress
    rw [target106822]
    exact ⟨move106822, price45340⟩

end Levine.RankThreeLowCharts.Chart1037
