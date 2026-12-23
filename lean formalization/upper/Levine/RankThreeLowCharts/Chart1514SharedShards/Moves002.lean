import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115611 : moveTest 115611 = true := by kernel_check_true
private theorem target115611 : target (flat 115611) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115612 : moveTest 115612 = true := by kernel_check_true
private theorem target115612 : target (flat 115612) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115613 : moveTest 115613 = true := by kernel_check_true
private theorem target115613 : target (flat 115613) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115614 : moveTest 115614 = true := by kernel_check_true
private theorem target115614 : target (flat 115614) = 50466 := of_decide_eq_true (by kernel_check_true)

private theorem move115615 : moveTest 115615 = true := by kernel_check_true
private theorem target115615 : target (flat 115615) = 50462 := of_decide_eq_true (by kernel_check_true)

private theorem move115616 : moveTest 115616 = true := by kernel_check_true
private theorem target115616 : target (flat 115616) = 50470 := of_decide_eq_true (by kernel_check_true)

private theorem move115617 : moveTest 115617 = true := by kernel_check_true
private theorem target115617 : target (flat 115617) = 50478 := of_decide_eq_true (by kernel_check_true)

private theorem move115618 : moveTest 115618 = true := by kernel_check_true
private theorem target115618 : target (flat 115618) = 50445 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 115611 ≤ a) (hi : a < 115619) :
    CheckedAddress a := by
  have choice : a = 115611 ∨ a = 115612 ∨ a = 115613 ∨ a = 115614 ∨ a = 115615 ∨ a = 115616 ∨ a = 115617 ∨ a = 115618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115611]
    exact ⟨move115611, price50462⟩
  · unfold CheckedAddress
    rw [target115612]
    exact ⟨move115612, price50470⟩
  · unfold CheckedAddress
    rw [target115613]
    exact ⟨move115613, price50478⟩
  · unfold CheckedAddress
    rw [target115614]
    exact ⟨move115614, price50466⟩
  · unfold CheckedAddress
    rw [target115615]
    exact ⟨move115615, price50462⟩
  · unfold CheckedAddress
    rw [target115616]
    exact ⟨move115616, price50470⟩
  · unfold CheckedAddress
    rw [target115617]
    exact ⟨move115617, price50478⟩
  · unfold CheckedAddress
    rw [target115618]
    exact ⟨move115618, price50445⟩

end Levine.RankThreeLowCharts.Chart1514
