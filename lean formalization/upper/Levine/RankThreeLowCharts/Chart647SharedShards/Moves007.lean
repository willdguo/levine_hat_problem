import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89109 : moveTest 89109 = true := by kernel_check_true
private theorem target89109 : target (flat 89109) = 36373 := of_decide_eq_true (by kernel_check_true)

private theorem move89110 : moveTest 89110 = true := by kernel_check_true
private theorem target89110 : target (flat 89110) = 36374 := of_decide_eq_true (by kernel_check_true)

private theorem move89111 : moveTest 89111 = true := by kernel_check_true
private theorem target89111 : target (flat 89111) = 36311 := of_decide_eq_true (by kernel_check_true)

private theorem move89112 : moveTest 89112 = true := by kernel_check_true
private theorem target89112 : target (flat 89112) = 36354 := of_decide_eq_true (by kernel_check_true)

private theorem move89113 : moveTest 89113 = true := by kernel_check_true
private theorem target89113 : target (flat 89113) = 36339 := of_decide_eq_true (by kernel_check_true)

private theorem move89114 : moveTest 89114 = true := by kernel_check_true
private theorem target89114 : target (flat 89114) = 36375 := of_decide_eq_true (by kernel_check_true)

private theorem move89115 : moveTest 89115 = true := by kernel_check_true
private theorem target89115 : target (flat 89115) = 36315 := of_decide_eq_true (by kernel_check_true)

private theorem move89116 : moveTest 89116 = true := by kernel_check_true
private theorem target89116 : target (flat 89116) = 36379 := of_decide_eq_true (by kernel_check_true)

private theorem move89117 : moveTest 89117 = true := by kernel_check_true
private theorem target89117 : target (flat 89117) = 36377 := of_decide_eq_true (by kernel_check_true)

private theorem move89118 : moveTest 89118 = true := by kernel_check_true
private theorem target89118 : target (flat 89118) = 36360 := of_decide_eq_true (by kernel_check_true)

private theorem move89119 : moveTest 89119 = true := by kernel_check_true
private theorem target89119 : target (flat 89119) = 36366 := of_decide_eq_true (by kernel_check_true)

private theorem move89120 : moveTest 89120 = true := by kernel_check_true
private theorem target89120 : target (flat 89120) = 36357 := of_decide_eq_true (by kernel_check_true)

private theorem move89121 : moveTest 89121 = true := by kernel_check_true
private theorem target89121 : target (flat 89121) = 36326 := of_decide_eq_true (by kernel_check_true)

private theorem move89122 : moveTest 89122 = true := by kernel_check_true
private theorem target89122 : target (flat 89122) = 36350 := of_decide_eq_true (by kernel_check_true)

private theorem move89123 : moveTest 89123 = true := by kernel_check_true
private theorem target89123 : target (flat 89123) = 36369 := of_decide_eq_true (by kernel_check_true)

private theorem move89124 : moveTest 89124 = true := by kernel_check_true
private theorem target89124 : target (flat 89124) = 36342 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 89109 ≤ a) (hi : a < 89125) :
    CheckedAddress a := by
  have choice : a = 89109 ∨ a = 89110 ∨ a = 89111 ∨ a = 89112 ∨ a = 89113 ∨ a = 89114 ∨ a = 89115 ∨ a = 89116 ∨ a = 89117 ∨ a = 89118 ∨ a = 89119 ∨ a = 89120 ∨ a = 89121 ∨ a = 89122 ∨ a = 89123 ∨ a = 89124 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89109]
    exact ⟨move89109, price36373⟩
  · unfold CheckedAddress
    rw [target89110]
    exact ⟨move89110, price36374⟩
  · unfold CheckedAddress
    rw [target89111]
    exact ⟨move89111, price36311⟩
  · unfold CheckedAddress
    rw [target89112]
    exact ⟨move89112, price36354⟩
  · unfold CheckedAddress
    rw [target89113]
    exact ⟨move89113, price36339⟩
  · unfold CheckedAddress
    rw [target89114]
    exact ⟨move89114, price36375⟩
  · unfold CheckedAddress
    rw [target89115]
    exact ⟨move89115, price36315⟩
  · unfold CheckedAddress
    rw [target89116]
    exact ⟨move89116, price36379⟩
  · unfold CheckedAddress
    rw [target89117]
    exact ⟨move89117, price36377⟩
  · unfold CheckedAddress
    rw [target89118]
    exact ⟨move89118, price36360⟩
  · unfold CheckedAddress
    rw [target89119]
    exact ⟨move89119, price36366⟩
  · unfold CheckedAddress
    rw [target89120]
    exact ⟨move89120, price36357⟩
  · unfold CheckedAddress
    rw [target89121]
    exact ⟨move89121, price36326⟩
  · unfold CheckedAddress
    rw [target89122]
    exact ⟨move89122, price36350⟩
  · unfold CheckedAddress
    rw [target89123]
    exact ⟨move89123, price36369⟩
  · unfold CheckedAddress
    rw [target89124]
    exact ⟨move89124, price36342⟩

end Levine.RankThreeLowCharts.Chart647
