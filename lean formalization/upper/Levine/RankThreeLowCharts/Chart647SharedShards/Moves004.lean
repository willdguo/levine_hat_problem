import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89061 : moveTest 89061 = true := by kernel_check_true
private theorem target89061 : target (flat 89061) = 36312 := of_decide_eq_true (by kernel_check_true)

private theorem move89062 : moveTest 89062 = true := by kernel_check_true
private theorem target89062 : target (flat 89062) = 36336 := of_decide_eq_true (by kernel_check_true)

private theorem move89063 : moveTest 89063 = true := by kernel_check_true
private theorem target89063 : target (flat 89063) = 36355 := of_decide_eq_true (by kernel_check_true)

private theorem move89064 : moveTest 89064 = true := by kernel_check_true
private theorem target89064 : target (flat 89064) = 36340 := of_decide_eq_true (by kernel_check_true)

private theorem move89065 : moveTest 89065 = true := by kernel_check_true
private theorem target89065 : target (flat 89065) = 36316 := of_decide_eq_true (by kernel_check_true)

private theorem move89066 : moveTest 89066 = true := by kernel_check_true
private theorem target89066 : target (flat 89066) = 36356 := of_decide_eq_true (by kernel_check_true)

private theorem move89067 : moveTest 89067 = true := by kernel_check_true
private theorem target89067 : target (flat 89067) = 36341 := of_decide_eq_true (by kernel_check_true)

private theorem move89068 : moveTest 89068 = true := by kernel_check_true
private theorem target89068 : target (flat 89068) = 36317 := of_decide_eq_true (by kernel_check_true)

private theorem move89069 : moveTest 89069 = true := by kernel_check_true
private theorem target89069 : target (flat 89069) = 36359 := of_decide_eq_true (by kernel_check_true)

private theorem move89070 : moveTest 89070 = true := by kernel_check_true
private theorem target89070 : target (flat 89070) = 36344 := of_decide_eq_true (by kernel_check_true)

private theorem move89071 : moveTest 89071 = true := by kernel_check_true
private theorem target89071 : target (flat 89071) = 36320 := of_decide_eq_true (by kernel_check_true)

private theorem move89072 : moveTest 89072 = true := by kernel_check_true
private theorem target89072 : target (flat 89072) = 36325 := of_decide_eq_true (by kernel_check_true)

private theorem move89073 : moveTest 89073 = true := by kernel_check_true
private theorem target89073 : target (flat 89073) = 36347 := of_decide_eq_true (by kernel_check_true)

private theorem move89074 : moveTest 89074 = true := by kernel_check_true
private theorem target89074 : target (flat 89074) = 36365 := of_decide_eq_true (by kernel_check_true)

private theorem move89075 : moveTest 89075 = true := by kernel_check_true
private theorem target89075 : target (flat 89075) = 36368 := of_decide_eq_true (by kernel_check_true)

private theorem move89076 : moveTest 89076 = true := by kernel_check_true
private theorem target89076 : target (flat 89076) = 36358 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 89061 ≤ a) (hi : a < 89077) :
    CheckedAddress a := by
  have choice : a = 89061 ∨ a = 89062 ∨ a = 89063 ∨ a = 89064 ∨ a = 89065 ∨ a = 89066 ∨ a = 89067 ∨ a = 89068 ∨ a = 89069 ∨ a = 89070 ∨ a = 89071 ∨ a = 89072 ∨ a = 89073 ∨ a = 89074 ∨ a = 89075 ∨ a = 89076 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89061]
    exact ⟨move89061, price36312⟩
  · unfold CheckedAddress
    rw [target89062]
    exact ⟨move89062, price36336⟩
  · unfold CheckedAddress
    rw [target89063]
    exact ⟨move89063, price36355⟩
  · unfold CheckedAddress
    rw [target89064]
    exact ⟨move89064, price36340⟩
  · unfold CheckedAddress
    rw [target89065]
    exact ⟨move89065, price36316⟩
  · unfold CheckedAddress
    rw [target89066]
    exact ⟨move89066, price36356⟩
  · unfold CheckedAddress
    rw [target89067]
    exact ⟨move89067, price36341⟩
  · unfold CheckedAddress
    rw [target89068]
    exact ⟨move89068, price36317⟩
  · unfold CheckedAddress
    rw [target89069]
    exact ⟨move89069, price36359⟩
  · unfold CheckedAddress
    rw [target89070]
    exact ⟨move89070, price36344⟩
  · unfold CheckedAddress
    rw [target89071]
    exact ⟨move89071, price36320⟩
  · unfold CheckedAddress
    rw [target89072]
    exact ⟨move89072, price36325⟩
  · unfold CheckedAddress
    rw [target89073]
    exact ⟨move89073, price36347⟩
  · unfold CheckedAddress
    rw [target89074]
    exact ⟨move89074, price36365⟩
  · unfold CheckedAddress
    rw [target89075]
    exact ⟨move89075, price36368⟩
  · unfold CheckedAddress
    rw [target89076]
    exact ⟨move89076, price36358⟩

end Levine.RankThreeLowCharts.Chart647
