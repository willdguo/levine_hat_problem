import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106991 : moveTest 106991 = true := by kernel_check_true
private theorem target106991 : target (flat 106991) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106992 : moveTest 106992 = true := by kernel_check_true
private theorem target106992 : target (flat 106992) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106993 : moveTest 106993 = true := by kernel_check_true
private theorem target106993 : target (flat 106993) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106994 : moveTest 106994 = true := by kernel_check_true
private theorem target106994 : target (flat 106994) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106995 : moveTest 106995 = true := by kernel_check_true
private theorem target106995 : target (flat 106995) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106996 : moveTest 106996 = true := by kernel_check_true
private theorem target106996 : target (flat 106996) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106997 : moveTest 106997 = true := by kernel_check_true
private theorem target106997 : target (flat 106997) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106998 : moveTest 106998 = true := by kernel_check_true
private theorem target106998 : target (flat 106998) = 45339 := of_decide_eq_true (by kernel_check_true)

theorem moves48 (a : ℕ) (lo : 106991 ≤ a) (hi : a < 106999) :
    CheckedAddress a := by
  have choice : a = 106991 ∨ a = 106992 ∨ a = 106993 ∨ a = 106994 ∨ a = 106995 ∨ a = 106996 ∨ a = 106997 ∨ a = 106998 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106991]
    exact ⟨move106991, price45332⟩
  · unfold CheckedAddress
    rw [target106992]
    exact ⟨move106992, price45327⟩
  · unfold CheckedAddress
    rw [target106993]
    exact ⟨move106993, price45346⟩
  · unfold CheckedAddress
    rw [target106994]
    exact ⟨move106994, price45344⟩
  · unfold CheckedAddress
    rw [target106995]
    exact ⟨move106995, price45350⟩
  · unfold CheckedAddress
    rw [target106996]
    exact ⟨move106996, price45349⟩
  · unfold CheckedAddress
    rw [target106997]
    exact ⟨move106997, price45348⟩
  · unfold CheckedAddress
    rw [target106998]
    exact ⟨move106998, price45339⟩

end Levine.RankThreeLowCharts.Chart1037
