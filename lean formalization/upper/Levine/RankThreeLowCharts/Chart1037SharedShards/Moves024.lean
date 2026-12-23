import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106799 : moveTest 106799 = true := by kernel_check_true
private theorem target106799 : target (flat 106799) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106800 : moveTest 106800 = true := by kernel_check_true
private theorem target106800 : target (flat 106800) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106801 : moveTest 106801 = true := by kernel_check_true
private theorem target106801 : target (flat 106801) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106802 : moveTest 106802 = true := by kernel_check_true
private theorem target106802 : target (flat 106802) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106803 : moveTest 106803 = true := by kernel_check_true
private theorem target106803 : target (flat 106803) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106804 : moveTest 106804 = true := by kernel_check_true
private theorem target106804 : target (flat 106804) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106805 : moveTest 106805 = true := by kernel_check_true
private theorem target106805 : target (flat 106805) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106806 : moveTest 106806 = true := by kernel_check_true
private theorem target106806 : target (flat 106806) = 45336 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 106799 ≤ a) (hi : a < 106807) :
    CheckedAddress a := by
  have choice : a = 106799 ∨ a = 106800 ∨ a = 106801 ∨ a = 106802 ∨ a = 106803 ∨ a = 106804 ∨ a = 106805 ∨ a = 106806 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106799]
    exact ⟨move106799, price45347⟩
  · unfold CheckedAddress
    rw [target106800]
    exact ⟨move106800, price45343⟩
  · unfold CheckedAddress
    rw [target106801]
    exact ⟨move106801, price45326⟩
  · unfold CheckedAddress
    rw [target106802]
    exact ⟨move106802, price45324⟩
  · unfold CheckedAddress
    rw [target106803]
    exact ⟨move106803, price45341⟩
  · unfold CheckedAddress
    rw [target106804]
    exact ⟨move106804, price45337⟩
  · unfold CheckedAddress
    rw [target106805]
    exact ⟨move106805, price45346⟩
  · unfold CheckedAddress
    rw [target106806]
    exact ⟨move106806, price45336⟩

end Levine.RankThreeLowCharts.Chart1037
