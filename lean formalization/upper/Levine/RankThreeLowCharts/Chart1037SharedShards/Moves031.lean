import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106855 : moveTest 106855 = true := by kernel_check_true
private theorem target106855 : target (flat 106855) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106856 : moveTest 106856 = true := by kernel_check_true
private theorem target106856 : target (flat 106856) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106857 : moveTest 106857 = true := by kernel_check_true
private theorem target106857 : target (flat 106857) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106858 : moveTest 106858 = true := by kernel_check_true
private theorem target106858 : target (flat 106858) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106859 : moveTest 106859 = true := by kernel_check_true
private theorem target106859 : target (flat 106859) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106860 : moveTest 106860 = true := by kernel_check_true
private theorem target106860 : target (flat 106860) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106861 : moveTest 106861 = true := by kernel_check_true
private theorem target106861 : target (flat 106861) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106862 : moveTest 106862 = true := by kernel_check_true
private theorem target106862 : target (flat 106862) = 45337 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 106855 ≤ a) (hi : a < 106863) :
    CheckedAddress a := by
  have choice : a = 106855 ∨ a = 106856 ∨ a = 106857 ∨ a = 106858 ∨ a = 106859 ∨ a = 106860 ∨ a = 106861 ∨ a = 106862 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106855]
    exact ⟨move106855, price45331⟩
  · unfold CheckedAddress
    rw [target106856]
    exact ⟨move106856, price45341⟩
  · unfold CheckedAddress
    rw [target106857]
    exact ⟨move106857, price45341⟩
  · unfold CheckedAddress
    rw [target106858]
    exact ⟨move106858, price45339⟩
  · unfold CheckedAddress
    rw [target106859]
    exact ⟨move106859, price45348⟩
  · unfold CheckedAddress
    rw [target106860]
    exact ⟨move106860, price45333⟩
  · unfold CheckedAddress
    rw [target106861]
    exact ⟨move106861, price45329⟩
  · unfold CheckedAddress
    rw [target106862]
    exact ⟨move106862, price45337⟩

end Levine.RankThreeLowCharts.Chart1037
