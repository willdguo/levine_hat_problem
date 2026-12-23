import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86065 : moveTest 86065 = true := by kernel_check_true
private theorem target86065 : target (flat 86065) = 34728 := of_decide_eq_true (by kernel_check_true)

private theorem move86066 : moveTest 86066 = true := by kernel_check_true
private theorem target86066 : target (flat 86066) = 34699 := of_decide_eq_true (by kernel_check_true)

private theorem move86067 : moveTest 86067 = true := by kernel_check_true
private theorem target86067 : target (flat 86067) = 34725 := of_decide_eq_true (by kernel_check_true)

private theorem move86068 : moveTest 86068 = true := by kernel_check_true
private theorem target86068 : target (flat 86068) = 34724 := of_decide_eq_true (by kernel_check_true)

private theorem move86069 : moveTest 86069 = true := by kernel_check_true
private theorem target86069 : target (flat 86069) = 34726 := of_decide_eq_true (by kernel_check_true)

private theorem move86070 : moveTest 86070 = true := by kernel_check_true
private theorem target86070 : target (flat 86070) = 34727 := of_decide_eq_true (by kernel_check_true)

private theorem move86071 : moveTest 86071 = true := by kernel_check_true
private theorem target86071 : target (flat 86071) = 34721 := of_decide_eq_true (by kernel_check_true)

private theorem move86072 : moveTest 86072 = true := by kernel_check_true
private theorem target86072 : target (flat 86072) = 34719 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 86065 ≤ a) (hi : a < 86073) :
    CheckedAddress a := by
  have choice : a = 86065 ∨ a = 86066 ∨ a = 86067 ∨ a = 86068 ∨ a = 86069 ∨ a = 86070 ∨ a = 86071 ∨ a = 86072 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86065]
    exact ⟨move86065, price34728⟩
  · unfold CheckedAddress
    rw [target86066]
    exact ⟨move86066, price34699⟩
  · unfold CheckedAddress
    rw [target86067]
    exact ⟨move86067, price34725⟩
  · unfold CheckedAddress
    rw [target86068]
    exact ⟨move86068, price34724⟩
  · unfold CheckedAddress
    rw [target86069]
    exact ⟨move86069, price34726⟩
  · unfold CheckedAddress
    rw [target86070]
    exact ⟨move86070, price34727⟩
  · unfold CheckedAddress
    rw [target86071]
    exact ⟨move86071, price34721⟩
  · unfold CheckedAddress
    rw [target86072]
    exact ⟨move86072, price34719⟩

end Levine.RankThreeLowCharts.Chart588
