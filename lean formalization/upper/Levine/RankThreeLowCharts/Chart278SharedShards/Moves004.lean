import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56799 : moveTest 56799 = true := by kernel_check_true
private theorem target56799 : target (flat 56799) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56800 : moveTest 56800 = true := by kernel_check_true
private theorem target56800 : target (flat 56800) = 18828 := of_decide_eq_true (by kernel_check_true)

private theorem move56801 : moveTest 56801 = true := by kernel_check_true
private theorem target56801 : target (flat 56801) = 18847 := of_decide_eq_true (by kernel_check_true)

private theorem move56802 : moveTest 56802 = true := by kernel_check_true
private theorem target56802 : target (flat 56802) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56803 : moveTest 56803 = true := by kernel_check_true
private theorem target56803 : target (flat 56803) = 18836 := of_decide_eq_true (by kernel_check_true)

private theorem move56804 : moveTest 56804 = true := by kernel_check_true
private theorem target56804 : target (flat 56804) = 18837 := of_decide_eq_true (by kernel_check_true)

private theorem move56805 : moveTest 56805 = true := by kernel_check_true
private theorem target56805 : target (flat 56805) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56806 : moveTest 56806 = true := by kernel_check_true
private theorem target56806 : target (flat 56806) = 18846 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 56799 ≤ a) (hi : a < 56807) :
    CheckedAddress a := by
  have choice : a = 56799 ∨ a = 56800 ∨ a = 56801 ∨ a = 56802 ∨ a = 56803 ∨ a = 56804 ∨ a = 56805 ∨ a = 56806 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56799]
    exact ⟨move56799, price18840⟩
  · unfold CheckedAddress
    rw [target56800]
    exact ⟨move56800, price18828⟩
  · unfold CheckedAddress
    rw [target56801]
    exact ⟨move56801, price18847⟩
  · unfold CheckedAddress
    rw [target56802]
    exact ⟨move56802, price18838⟩
  · unfold CheckedAddress
    rw [target56803]
    exact ⟨move56803, price18836⟩
  · unfold CheckedAddress
    rw [target56804]
    exact ⟨move56804, price18837⟩
  · unfold CheckedAddress
    rw [target56805]
    exact ⟨move56805, price18835⟩
  · unfold CheckedAddress
    rw [target56806]
    exact ⟨move56806, price18846⟩

end Levine.RankThreeLowCharts.Chart278
