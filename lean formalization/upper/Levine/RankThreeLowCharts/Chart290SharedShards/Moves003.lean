import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58233 : moveTest 58233 = true := by kernel_check_true
private theorem target58233 : target (flat 58233) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58234 : moveTest 58234 = true := by kernel_check_true
private theorem target58234 : target (flat 58234) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58235 : moveTest 58235 = true := by kernel_check_true
private theorem target58235 : target (flat 58235) = 19144 := of_decide_eq_true (by kernel_check_true)

private theorem move58236 : moveTest 58236 = true := by kernel_check_true
private theorem target58236 : target (flat 58236) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58237 : moveTest 58237 = true := by kernel_check_true
private theorem target58237 : target (flat 58237) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58238 : moveTest 58238 = true := by kernel_check_true
private theorem target58238 : target (flat 58238) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58239 : moveTest 58239 = true := by kernel_check_true
private theorem target58239 : target (flat 58239) = 19165 := of_decide_eq_true (by kernel_check_true)

private theorem move58240 : moveTest 58240 = true := by kernel_check_true
private theorem target58240 : target (flat 58240) = 19165 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 58233 ≤ a) (hi : a < 58241) :
    CheckedAddress a := by
  have choice : a = 58233 ∨ a = 58234 ∨ a = 58235 ∨ a = 58236 ∨ a = 58237 ∨ a = 58238 ∨ a = 58239 ∨ a = 58240 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58233]
    exact ⟨move58233, price19151⟩
  · unfold CheckedAddress
    rw [target58234]
    exact ⟨move58234, price19151⟩
  · unfold CheckedAddress
    rw [target58235]
    exact ⟨move58235, price19144⟩
  · unfold CheckedAddress
    rw [target58236]
    exact ⟨move58236, price19159⟩
  · unfold CheckedAddress
    rw [target58237]
    exact ⟨move58237, price19159⟩
  · unfold CheckedAddress
    rw [target58238]
    exact ⟨move58238, price19162⟩
  · unfold CheckedAddress
    rw [target58239]
    exact ⟨move58239, price19165⟩
  · unfold CheckedAddress
    rw [target58240]
    exact ⟨move58240, price19165⟩

end Levine.RankThreeLowCharts.Chart290
