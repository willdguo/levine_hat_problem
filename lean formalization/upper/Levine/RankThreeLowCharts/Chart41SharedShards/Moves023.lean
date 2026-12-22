import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19051 : moveTest 19051 = true := by kernel_check_true
private theorem target19051 : target (flat 19051) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19052 : moveTest 19052 = true := by kernel_check_true
private theorem target19052 : target (flat 19052) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19053 : moveTest 19053 = true := by kernel_check_true
private theorem target19053 : target (flat 19053) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move19054 : moveTest 19054 = true := by kernel_check_true
private theorem target19054 : target (flat 19054) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19055 : moveTest 19055 = true := by kernel_check_true
private theorem target19055 : target (flat 19055) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19056 : moveTest 19056 = true := by kernel_check_true
private theorem target19056 : target (flat 19056) = 3262 := of_decide_eq_true (by kernel_check_true)

private theorem move19057 : moveTest 19057 = true := by kernel_check_true
private theorem target19057 : target (flat 19057) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move19058 : moveTest 19058 = true := by kernel_check_true
private theorem target19058 : target (flat 19058) = 3272 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 19051 ≤ a) (hi : a < 19059) :
    CheckedAddress a := by
  have choice : a = 19051 ∨ a = 19052 ∨ a = 19053 ∨ a = 19054 ∨ a = 19055 ∨ a = 19056 ∨ a = 19057 ∨ a = 19058 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19051]
    exact ⟨move19051, price3260⟩
  · unfold CheckedAddress
    rw [target19052]
    exact ⟨move19052, price3271⟩
  · unfold CheckedAddress
    rw [target19053]
    exact ⟨move19053, price3270⟩
  · unfold CheckedAddress
    rw [target19054]
    exact ⟨move19054, price3266⟩
  · unfold CheckedAddress
    rw [target19055]
    exact ⟨move19055, price3266⟩
  · unfold CheckedAddress
    rw [target19056]
    exact ⟨move19056, price3262⟩
  · unfold CheckedAddress
    rw [target19057]
    exact ⟨move19057, price3272⟩
  · unfold CheckedAddress
    rw [target19058]
    exact ⟨move19058, price3272⟩

end Levine.RankThreeLowCharts.Chart41
