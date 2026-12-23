import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34346 : moveTest 34346 = true := by kernel_check_true
private theorem target34346 : target (flat 34346) = 10888 := of_decide_eq_true (by kernel_check_true)

private theorem move34347 : moveTest 34347 = true := by kernel_check_true
private theorem target34347 : target (flat 34347) = 10889 := of_decide_eq_true (by kernel_check_true)

private theorem move34348 : moveTest 34348 = true := by kernel_check_true
private theorem target34348 : target (flat 34348) = 10889 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 34346 ≤ a) (hi : a < 34349) :
    CheckedAddress a := by
  have choice : a = 34346 ∨ a = 34347 ∨ a = 34348 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34346]
    exact ⟨move34346, price10888⟩
  · unfold CheckedAddress
    rw [target34347]
    exact ⟨move34347, price10889⟩
  · unfold CheckedAddress
    rw [target34348]
    exact ⟨move34348, price10889⟩

end Levine.RankThreeLowCharts.Chart103
