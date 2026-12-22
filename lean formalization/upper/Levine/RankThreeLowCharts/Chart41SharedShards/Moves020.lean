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

private theorem move19027 : moveTest 19027 = true := by kernel_check_true
private theorem target19027 : target (flat 19027) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19028 : moveTest 19028 = true := by kernel_check_true
private theorem target19028 : target (flat 19028) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move19029 : moveTest 19029 = true := by kernel_check_true
private theorem target19029 : target (flat 19029) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19030 : moveTest 19030 = true := by kernel_check_true
private theorem target19030 : target (flat 19030) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19031 : moveTest 19031 = true := by kernel_check_true
private theorem target19031 : target (flat 19031) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19032 : moveTest 19032 = true := by kernel_check_true
private theorem target19032 : target (flat 19032) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19033 : moveTest 19033 = true := by kernel_check_true
private theorem target19033 : target (flat 19033) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19034 : moveTest 19034 = true := by kernel_check_true
private theorem target19034 : target (flat 19034) = 3266 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 19027 ≤ a) (hi : a < 19035) :
    CheckedAddress a := by
  have choice : a = 19027 ∨ a = 19028 ∨ a = 19029 ∨ a = 19030 ∨ a = 19031 ∨ a = 19032 ∨ a = 19033 ∨ a = 19034 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19027]
    exact ⟨move19027, price3266⟩
  · unfold CheckedAddress
    rw [target19028]
    exact ⟨move19028, price3270⟩
  · unfold CheckedAddress
    rw [target19029]
    exact ⟨move19029, price3260⟩
  · unfold CheckedAddress
    rw [target19030]
    exact ⟨move19030, price3271⟩
  · unfold CheckedAddress
    rw [target19031]
    exact ⟨move19031, price3260⟩
  · unfold CheckedAddress
    rw [target19032]
    exact ⟨move19032, price3271⟩
  · unfold CheckedAddress
    rw [target19033]
    exact ⟨move19033, price3266⟩
  · unfold CheckedAddress
    rw [target19034]
    exact ⟨move19034, price3266⟩

end Levine.RankThreeLowCharts.Chart41
