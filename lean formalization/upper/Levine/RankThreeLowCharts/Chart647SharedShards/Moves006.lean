import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89093 : moveTest 89093 = true := by kernel_check_true
private theorem target89093 : target (flat 89093) = 36308 := of_decide_eq_true (by kernel_check_true)

private theorem move89094 : moveTest 89094 = true := by kernel_check_true
private theorem target89094 : target (flat 89094) = 36335 := of_decide_eq_true (by kernel_check_true)

private theorem move89095 : moveTest 89095 = true := by kernel_check_true
private theorem target89095 : target (flat 89095) = 36353 := of_decide_eq_true (by kernel_check_true)

private theorem move89096 : moveTest 89096 = true := by kernel_check_true
private theorem target89096 : target (flat 89096) = 36338 := of_decide_eq_true (by kernel_check_true)

private theorem move89097 : moveTest 89097 = true := by kernel_check_true
private theorem target89097 : target (flat 89097) = 36314 := of_decide_eq_true (by kernel_check_true)

private theorem move89098 : moveTest 89098 = true := by kernel_check_true
private theorem target89098 : target (flat 89098) = 36378 := of_decide_eq_true (by kernel_check_true)

private theorem move89099 : moveTest 89099 = true := by kernel_check_true
private theorem target89099 : target (flat 89099) = 36376 := of_decide_eq_true (by kernel_check_true)

private theorem move89100 : moveTest 89100 = true := by kernel_check_true
private theorem target89100 : target (flat 89100) = 36323 := of_decide_eq_true (by kernel_check_true)

private theorem move89101 : moveTest 89101 = true := by kernel_check_true
private theorem target89101 : target (flat 89101) = 36345 := of_decide_eq_true (by kernel_check_true)

private theorem move89102 : moveTest 89102 = true := by kernel_check_true
private theorem target89102 : target (flat 89102) = 36363 := of_decide_eq_true (by kernel_check_true)

private theorem move89103 : moveTest 89103 = true := by kernel_check_true
private theorem target89103 : target (flat 89103) = 36337 := of_decide_eq_true (by kernel_check_true)

private theorem move89104 : moveTest 89104 = true := by kernel_check_true
private theorem target89104 : target (flat 89104) = 36357 := of_decide_eq_true (by kernel_check_true)

private theorem move89105 : moveTest 89105 = true := by kernel_check_true
private theorem target89105 : target (flat 89105) = 36348 := of_decide_eq_true (by kernel_check_true)

private theorem move89106 : moveTest 89106 = true := by kernel_check_true
private theorem target89106 : target (flat 89106) = 36342 := of_decide_eq_true (by kernel_check_true)

private theorem move89107 : moveTest 89107 = true := by kernel_check_true
private theorem target89107 : target (flat 89107) = 36329 := of_decide_eq_true (by kernel_check_true)

private theorem move89108 : moveTest 89108 = true := by kernel_check_true
private theorem target89108 : target (flat 89108) = 36318 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 89093 ≤ a) (hi : a < 89109) :
    CheckedAddress a := by
  have choice : a = 89093 ∨ a = 89094 ∨ a = 89095 ∨ a = 89096 ∨ a = 89097 ∨ a = 89098 ∨ a = 89099 ∨ a = 89100 ∨ a = 89101 ∨ a = 89102 ∨ a = 89103 ∨ a = 89104 ∨ a = 89105 ∨ a = 89106 ∨ a = 89107 ∨ a = 89108 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89093]
    exact ⟨move89093, price36308⟩
  · unfold CheckedAddress
    rw [target89094]
    exact ⟨move89094, price36335⟩
  · unfold CheckedAddress
    rw [target89095]
    exact ⟨move89095, price36353⟩
  · unfold CheckedAddress
    rw [target89096]
    exact ⟨move89096, price36338⟩
  · unfold CheckedAddress
    rw [target89097]
    exact ⟨move89097, price36314⟩
  · unfold CheckedAddress
    rw [target89098]
    exact ⟨move89098, price36378⟩
  · unfold CheckedAddress
    rw [target89099]
    exact ⟨move89099, price36376⟩
  · unfold CheckedAddress
    rw [target89100]
    exact ⟨move89100, price36323⟩
  · unfold CheckedAddress
    rw [target89101]
    exact ⟨move89101, price36345⟩
  · unfold CheckedAddress
    rw [target89102]
    exact ⟨move89102, price36363⟩
  · unfold CheckedAddress
    rw [target89103]
    exact ⟨move89103, price36337⟩
  · unfold CheckedAddress
    rw [target89104]
    exact ⟨move89104, price36357⟩
  · unfold CheckedAddress
    rw [target89105]
    exact ⟨move89105, price36348⟩
  · unfold CheckedAddress
    rw [target89106]
    exact ⟨move89106, price36342⟩
  · unfold CheckedAddress
    rw [target89107]
    exact ⟨move89107, price36329⟩
  · unfold CheckedAddress
    rw [target89108]
    exact ⟨move89108, price36318⟩

end Levine.RankThreeLowCharts.Chart647
