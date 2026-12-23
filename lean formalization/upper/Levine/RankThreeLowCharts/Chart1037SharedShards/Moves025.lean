import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106807 : moveTest 106807 = true := by kernel_check_true
private theorem target106807 : target (flat 106807) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106808 : moveTest 106808 = true := by kernel_check_true
private theorem target106808 : target (flat 106808) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106809 : moveTest 106809 = true := by kernel_check_true
private theorem target106809 : target (flat 106809) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106810 : moveTest 106810 = true := by kernel_check_true
private theorem target106810 : target (flat 106810) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106811 : moveTest 106811 = true := by kernel_check_true
private theorem target106811 : target (flat 106811) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106812 : moveTest 106812 = true := by kernel_check_true
private theorem target106812 : target (flat 106812) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106813 : moveTest 106813 = true := by kernel_check_true
private theorem target106813 : target (flat 106813) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106814 : moveTest 106814 = true := by kernel_check_true
private theorem target106814 : target (flat 106814) = 45331 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 106807 ≤ a) (hi : a < 106815) :
    CheckedAddress a := by
  have choice : a = 106807 ∨ a = 106808 ∨ a = 106809 ∨ a = 106810 ∨ a = 106811 ∨ a = 106812 ∨ a = 106813 ∨ a = 106814 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106807]
    exact ⟨move106807, price45343⟩
  · unfold CheckedAddress
    rw [target106808]
    exact ⟨move106808, price45347⟩
  · unfold CheckedAddress
    rw [target106809]
    exact ⟨move106809, price45334⟩
  · unfold CheckedAddress
    rw [target106810]
    exact ⟨move106810, price45344⟩
  · unfold CheckedAddress
    rw [target106811]
    exact ⟨move106811, price45348⟩
  · unfold CheckedAddress
    rw [target106812]
    exact ⟨move106812, price45328⟩
  · unfold CheckedAddress
    rw [target106813]
    exact ⟨move106813, price45345⟩
  · unfold CheckedAddress
    rw [target106814]
    exact ⟨move106814, price45331⟩

end Levine.RankThreeLowCharts.Chart1037
