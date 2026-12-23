import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66254 : moveTest 66254 = true := by kernel_check_true
private theorem target66254 : target (flat 66254) = 23209 := of_decide_eq_true (by kernel_check_true)

private theorem move66255 : moveTest 66255 = true := by kernel_check_true
private theorem target66255 : target (flat 66255) = 23142 := of_decide_eq_true (by kernel_check_true)

private theorem move66256 : moveTest 66256 = true := by kernel_check_true
private theorem target66256 : target (flat 66256) = 23231 := of_decide_eq_true (by kernel_check_true)

private theorem move66257 : moveTest 66257 = true := by kernel_check_true
private theorem target66257 : target (flat 66257) = 23169 := of_decide_eq_true (by kernel_check_true)

private theorem move66258 : moveTest 66258 = true := by kernel_check_true
private theorem target66258 : target (flat 66258) = 23197 := of_decide_eq_true (by kernel_check_true)

private theorem move66259 : moveTest 66259 = true := by kernel_check_true
private theorem target66259 : target (flat 66259) = 23219 := of_decide_eq_true (by kernel_check_true)

private theorem move66260 : moveTest 66260 = true := by kernel_check_true
private theorem target66260 : target (flat 66260) = 23160 := of_decide_eq_true (by kernel_check_true)

private theorem move66261 : moveTest 66261 = true := by kernel_check_true
private theorem target66261 : target (flat 66261) = 23210 := of_decide_eq_true (by kernel_check_true)

private theorem move66262 : moveTest 66262 = true := by kernel_check_true
private theorem target66262 : target (flat 66262) = 23227 := of_decide_eq_true (by kernel_check_true)

private theorem move66263 : moveTest 66263 = true := by kernel_check_true
private theorem target66263 : target (flat 66263) = 23161 := of_decide_eq_true (by kernel_check_true)

private theorem move66264 : moveTest 66264 = true := by kernel_check_true
private theorem target66264 : target (flat 66264) = 23189 := of_decide_eq_true (by kernel_check_true)

private theorem move66265 : moveTest 66265 = true := by kernel_check_true
private theorem target66265 : target (flat 66265) = 23211 := of_decide_eq_true (by kernel_check_true)

private theorem move66266 : moveTest 66266 = true := by kernel_check_true
private theorem target66266 : target (flat 66266) = 23141 := of_decide_eq_true (by kernel_check_true)

private theorem move66267 : moveTest 66267 = true := by kernel_check_true
private theorem target66267 : target (flat 66267) = 23134 := of_decide_eq_true (by kernel_check_true)

private theorem move66268 : moveTest 66268 = true := by kernel_check_true
private theorem target66268 : target (flat 66268) = 23133 := of_decide_eq_true (by kernel_check_true)

private theorem move66269 : moveTest 66269 = true := by kernel_check_true
private theorem target66269 : target (flat 66269) = 23168 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 66254 ≤ a) (hi : a < 66270) :
    CheckedAddress a := by
  have choice : a = 66254 ∨ a = 66255 ∨ a = 66256 ∨ a = 66257 ∨ a = 66258 ∨ a = 66259 ∨ a = 66260 ∨ a = 66261 ∨ a = 66262 ∨ a = 66263 ∨ a = 66264 ∨ a = 66265 ∨ a = 66266 ∨ a = 66267 ∨ a = 66268 ∨ a = 66269 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66254]
    exact ⟨move66254, price23209⟩
  · unfold CheckedAddress
    rw [target66255]
    exact ⟨move66255, price23142⟩
  · unfold CheckedAddress
    rw [target66256]
    exact ⟨move66256, price23231⟩
  · unfold CheckedAddress
    rw [target66257]
    exact ⟨move66257, price23169⟩
  · unfold CheckedAddress
    rw [target66258]
    exact ⟨move66258, price23197⟩
  · unfold CheckedAddress
    rw [target66259]
    exact ⟨move66259, price23219⟩
  · unfold CheckedAddress
    rw [target66260]
    exact ⟨move66260, price23160⟩
  · unfold CheckedAddress
    rw [target66261]
    exact ⟨move66261, price23210⟩
  · unfold CheckedAddress
    rw [target66262]
    exact ⟨move66262, price23227⟩
  · unfold CheckedAddress
    rw [target66263]
    exact ⟨move66263, price23161⟩
  · unfold CheckedAddress
    rw [target66264]
    exact ⟨move66264, price23189⟩
  · unfold CheckedAddress
    rw [target66265]
    exact ⟨move66265, price23211⟩
  · unfold CheckedAddress
    rw [target66266]
    exact ⟨move66266, price23141⟩
  · unfold CheckedAddress
    rw [target66267]
    exact ⟨move66267, price23134⟩
  · unfold CheckedAddress
    rw [target66268]
    exact ⟨move66268, price23133⟩
  · unfold CheckedAddress
    rw [target66269]
    exact ⟨move66269, price23168⟩

end Levine.RankThreeLowCharts.Chart377
