import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107235 : moveTest 107235 = true := by kernel_check_true
private theorem target107235 : target (flat 107235) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107236 : moveTest 107236 = true := by kernel_check_true
private theorem target107236 : target (flat 107236) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107237 : moveTest 107237 = true := by kernel_check_true
private theorem target107237 : target (flat 107237) = 45367 := of_decide_eq_true (by kernel_check_true)

private theorem move107238 : moveTest 107238 = true := by kernel_check_true
private theorem target107238 : target (flat 107238) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107239 : moveTest 107239 = true := by kernel_check_true
private theorem target107239 : target (flat 107239) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107240 : moveTest 107240 = true := by kernel_check_true
private theorem target107240 : target (flat 107240) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107241 : moveTest 107241 = true := by kernel_check_true
private theorem target107241 : target (flat 107241) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107242 : moveTest 107242 = true := by kernel_check_true
private theorem target107242 : target (flat 107242) = 45368 := of_decide_eq_true (by kernel_check_true)


theorem moves24 (a : ℕ) (lo : 107235 ≤ a) (hi : a < 107243) :
    CheckedAddress a := by
  have choice : a = 107235 ∨ a = 107236 ∨ a = 107237 ∨ a = 107238 ∨ a = 107239 ∨ a = 107240 ∨ a = 107241 ∨ a = 107242 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107235]
    exact ⟨move107235, price45369⟩
  · unfold CheckedAddress
    rw [target107236]
    exact ⟨move107236, price45365⟩
  · unfold CheckedAddress
    rw [target107237]
    exact ⟨move107237, price45367⟩
  · unfold CheckedAddress
    rw [target107238]
    exact ⟨move107238, price45366⟩
  · unfold CheckedAddress
    rw [target107239]
    exact ⟨move107239, price45365⟩
  · unfold CheckedAddress
    rw [target107240]
    exact ⟨move107240, price45364⟩
  · unfold CheckedAddress
    rw [target107241]
    exact ⟨move107241, price45363⟩
  · unfold CheckedAddress
    rw [target107242]
    exact ⟨move107242, price45368⟩

end Levine.RankThreeLowCharts.Chart1043
