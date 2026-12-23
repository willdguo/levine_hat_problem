import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89029 : moveTest 89029 = true := by kernel_check_true
private theorem target89029 : target (flat 89029) = 36376 := of_decide_eq_true (by kernel_check_true)

private theorem move89030 : moveTest 89030 = true := by kernel_check_true
private theorem target89030 : target (flat 89030) = 36323 := of_decide_eq_true (by kernel_check_true)

private theorem move89031 : moveTest 89031 = true := by kernel_check_true
private theorem target89031 : target (flat 89031) = 36345 := of_decide_eq_true (by kernel_check_true)

private theorem move89032 : moveTest 89032 = true := by kernel_check_true
private theorem target89032 : target (flat 89032) = 36363 := of_decide_eq_true (by kernel_check_true)

private theorem move89033 : moveTest 89033 = true := by kernel_check_true
private theorem target89033 : target (flat 89033) = 36366 := of_decide_eq_true (by kernel_check_true)

private theorem move89034 : moveTest 89034 = true := by kernel_check_true
private theorem target89034 : target (flat 89034) = 36348 := of_decide_eq_true (by kernel_check_true)

private theorem move89035 : moveTest 89035 = true := by kernel_check_true
private theorem target89035 : target (flat 89035) = 36326 := of_decide_eq_true (by kernel_check_true)

private theorem move89036 : moveTest 89036 = true := by kernel_check_true
private theorem target89036 : target (flat 89036) = 36350 := of_decide_eq_true (by kernel_check_true)

private theorem move89037 : moveTest 89037 = true := by kernel_check_true
private theorem target89037 : target (flat 89037) = 36369 := of_decide_eq_true (by kernel_check_true)

private theorem move89038 : moveTest 89038 = true := by kernel_check_true
private theorem target89038 : target (flat 89038) = 36329 := of_decide_eq_true (by kernel_check_true)

private theorem move89039 : moveTest 89039 = true := by kernel_check_true
private theorem target89039 : target (flat 89039) = 36332 := of_decide_eq_true (by kernel_check_true)

private theorem move89040 : moveTest 89040 = true := by kernel_check_true
private theorem target89040 : target (flat 89040) = 36309 := of_decide_eq_true (by kernel_check_true)

private theorem move89041 : moveTest 89041 = true := by kernel_check_true
private theorem target89041 : target (flat 89041) = 36336 := of_decide_eq_true (by kernel_check_true)

private theorem move89042 : moveTest 89042 = true := by kernel_check_true
private theorem target89042 : target (flat 89042) = 36356 := of_decide_eq_true (by kernel_check_true)

private theorem move89043 : moveTest 89043 = true := by kernel_check_true
private theorem target89043 : target (flat 89043) = 36341 := of_decide_eq_true (by kernel_check_true)

private theorem move89044 : moveTest 89044 = true := by kernel_check_true
private theorem target89044 : target (flat 89044) = 36317 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 89029 ≤ a) (hi : a < 89045) :
    CheckedAddress a := by
  have choice : a = 89029 ∨ a = 89030 ∨ a = 89031 ∨ a = 89032 ∨ a = 89033 ∨ a = 89034 ∨ a = 89035 ∨ a = 89036 ∨ a = 89037 ∨ a = 89038 ∨ a = 89039 ∨ a = 89040 ∨ a = 89041 ∨ a = 89042 ∨ a = 89043 ∨ a = 89044 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89029]
    exact ⟨move89029, price36376⟩
  · unfold CheckedAddress
    rw [target89030]
    exact ⟨move89030, price36323⟩
  · unfold CheckedAddress
    rw [target89031]
    exact ⟨move89031, price36345⟩
  · unfold CheckedAddress
    rw [target89032]
    exact ⟨move89032, price36363⟩
  · unfold CheckedAddress
    rw [target89033]
    exact ⟨move89033, price36366⟩
  · unfold CheckedAddress
    rw [target89034]
    exact ⟨move89034, price36348⟩
  · unfold CheckedAddress
    rw [target89035]
    exact ⟨move89035, price36326⟩
  · unfold CheckedAddress
    rw [target89036]
    exact ⟨move89036, price36350⟩
  · unfold CheckedAddress
    rw [target89037]
    exact ⟨move89037, price36369⟩
  · unfold CheckedAddress
    rw [target89038]
    exact ⟨move89038, price36329⟩
  · unfold CheckedAddress
    rw [target89039]
    exact ⟨move89039, price36332⟩
  · unfold CheckedAddress
    rw [target89040]
    exact ⟨move89040, price36309⟩
  · unfold CheckedAddress
    rw [target89041]
    exact ⟨move89041, price36336⟩
  · unfold CheckedAddress
    rw [target89042]
    exact ⟨move89042, price36356⟩
  · unfold CheckedAddress
    rw [target89043]
    exact ⟨move89043, price36341⟩
  · unfold CheckedAddress
    rw [target89044]
    exact ⟨move89044, price36317⟩

end Levine.RankThreeLowCharts.Chart647
