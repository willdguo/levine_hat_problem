import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115835 : moveTest 115835 = true := by kernel_check_true
private theorem target115835 : target (flat 115835) = 50452 := of_decide_eq_true (by kernel_check_true)

private theorem move115836 : moveTest 115836 = true := by kernel_check_true
private theorem target115836 : target (flat 115836) = 50443 := of_decide_eq_true (by kernel_check_true)

private theorem move115837 : moveTest 115837 = true := by kernel_check_true
private theorem target115837 : target (flat 115837) = 50449 := of_decide_eq_true (by kernel_check_true)

private theorem move115838 : moveTest 115838 = true := by kernel_check_true
private theorem target115838 : target (flat 115838) = 50449 := of_decide_eq_true (by kernel_check_true)

private theorem move115839 : moveTest 115839 = true := by kernel_check_true
private theorem target115839 : target (flat 115839) = 50446 := of_decide_eq_true (by kernel_check_true)

private theorem move115840 : moveTest 115840 = true := by kernel_check_true
private theorem target115840 : target (flat 115840) = 50458 := of_decide_eq_true (by kernel_check_true)

private theorem move115841 : moveTest 115841 = true := by kernel_check_true
private theorem target115841 : target (flat 115841) = 50454 := of_decide_eq_true (by kernel_check_true)

private theorem move115842 : moveTest 115842 = true := by kernel_check_true
private theorem target115842 : target (flat 115842) = 50473 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 115835 ≤ a) (hi : a < 115843) :
    CheckedAddress a := by
  have choice : a = 115835 ∨ a = 115836 ∨ a = 115837 ∨ a = 115838 ∨ a = 115839 ∨ a = 115840 ∨ a = 115841 ∨ a = 115842 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115835]
    exact ⟨move115835, price50452⟩
  · unfold CheckedAddress
    rw [target115836]
    exact ⟨move115836, price50443⟩
  · unfold CheckedAddress
    rw [target115837]
    exact ⟨move115837, price50449⟩
  · unfold CheckedAddress
    rw [target115838]
    exact ⟨move115838, price50449⟩
  · unfold CheckedAddress
    rw [target115839]
    exact ⟨move115839, price50446⟩
  · unfold CheckedAddress
    rw [target115840]
    exact ⟨move115840, price50458⟩
  · unfold CheckedAddress
    rw [target115841]
    exact ⟨move115841, price50454⟩
  · unfold CheckedAddress
    rw [target115842]
    exact ⟨move115842, price50473⟩

end Levine.RankThreeLowCharts.Chart1514
