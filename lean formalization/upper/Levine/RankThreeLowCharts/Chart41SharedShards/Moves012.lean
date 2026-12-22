import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18963 : moveTest 18963 = true := by kernel_check_true
private theorem target18963 : target (flat 18963) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move18964 : moveTest 18964 = true := by kernel_check_true
private theorem target18964 : target (flat 18964) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move18965 : moveTest 18965 = true := by kernel_check_true
private theorem target18965 : target (flat 18965) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move18966 : moveTest 18966 = true := by kernel_check_true
private theorem target18966 : target (flat 18966) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18967 : moveTest 18967 = true := by kernel_check_true
private theorem target18967 : target (flat 18967) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move18968 : moveTest 18968 = true := by kernel_check_true
private theorem target18968 : target (flat 18968) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18969 : moveTest 18969 = true := by kernel_check_true
private theorem target18969 : target (flat 18969) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move18970 : moveTest 18970 = true := by kernel_check_true
private theorem target18970 : target (flat 18970) = 3266 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 18963 ≤ a) (hi : a < 18971) :
    CheckedAddress a := by
  have choice : a = 18963 ∨ a = 18964 ∨ a = 18965 ∨ a = 18966 ∨ a = 18967 ∨ a = 18968 ∨ a = 18969 ∨ a = 18970 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18963]
    exact ⟨move18963, price3266⟩
  · unfold CheckedAddress
    rw [target18964]
    exact ⟨move18964, price3270⟩
  · unfold CheckedAddress
    rw [target18965]
    exact ⟨move18965, price3260⟩
  · unfold CheckedAddress
    rw [target18966]
    exact ⟨move18966, price3271⟩
  · unfold CheckedAddress
    rw [target18967]
    exact ⟨move18967, price3260⟩
  · unfold CheckedAddress
    rw [target18968]
    exact ⟨move18968, price3271⟩
  · unfold CheckedAddress
    rw [target18969]
    exact ⟨move18969, price3266⟩
  · unfold CheckedAddress
    rw [target18970]
    exact ⟨move18970, price3266⟩

end Levine.RankThreeLowCharts.Chart41
