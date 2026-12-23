import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106751 : moveTest 106751 = true := by kernel_check_true
private theorem target106751 : target (flat 106751) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106752 : moveTest 106752 = true := by kernel_check_true
private theorem target106752 : target (flat 106752) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106753 : moveTest 106753 = true := by kernel_check_true
private theorem target106753 : target (flat 106753) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106754 : moveTest 106754 = true := by kernel_check_true
private theorem target106754 : target (flat 106754) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106755 : moveTest 106755 = true := by kernel_check_true
private theorem target106755 : target (flat 106755) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106756 : moveTest 106756 = true := by kernel_check_true
private theorem target106756 : target (flat 106756) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106757 : moveTest 106757 = true := by kernel_check_true
private theorem target106757 : target (flat 106757) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106758 : moveTest 106758 = true := by kernel_check_true
private theorem target106758 : target (flat 106758) = 45331 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 106751 ≤ a) (hi : a < 106759) :
    CheckedAddress a := by
  have choice : a = 106751 ∨ a = 106752 ∨ a = 106753 ∨ a = 106754 ∨ a = 106755 ∨ a = 106756 ∨ a = 106757 ∨ a = 106758 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106751]
    exact ⟨move106751, price45332⟩
  · unfold CheckedAddress
    rw [target106752]
    exact ⟨move106752, price45330⟩
  · unfold CheckedAddress
    rw [target106753]
    exact ⟨move106753, price45356⟩
  · unfold CheckedAddress
    rw [target106754]
    exact ⟨move106754, price45350⟩
  · unfold CheckedAddress
    rw [target106755]
    exact ⟨move106755, price45327⟩
  · unfold CheckedAddress
    rw [target106756]
    exact ⟨move106756, price45324⟩
  · unfold CheckedAddress
    rw [target106757]
    exact ⟨move106757, price45331⟩
  · unfold CheckedAddress
    rw [target106758]
    exact ⟨move106758, price45331⟩

end Levine.RankThreeLowCharts.Chart1037
