import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106999 : moveTest 106999 = true := by kernel_check_true
private theorem target106999 : target (flat 106999) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move107000 : moveTest 107000 = true := by kernel_check_true
private theorem target107000 : target (flat 107000) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move107001 : moveTest 107001 = true := by kernel_check_true
private theorem target107001 : target (flat 107001) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move107002 : moveTest 107002 = true := by kernel_check_true
private theorem target107002 : target (flat 107002) = 45339 := of_decide_eq_true (by kernel_check_true)

theorem moves49 (a : ℕ) (lo : 106999 ≤ a) (hi : a < 107003) :
    CheckedAddress a := by
  have choice : a = 106999 ∨ a = 107000 ∨ a = 107001 ∨ a = 107002 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106999]
    exact ⟨move106999, price45351⟩
  · unfold CheckedAddress
    rw [target107000]
    exact ⟨move107000, price45348⟩
  · unfold CheckedAddress
    rw [target107001]
    exact ⟨move107001, price45340⟩
  · unfold CheckedAddress
    rw [target107002]
    exact ⟨move107002, price45339⟩

end Levine.RankThreeLowCharts.Chart1037
