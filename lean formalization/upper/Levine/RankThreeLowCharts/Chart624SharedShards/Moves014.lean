import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87201 : moveTest 87201 = true := by kernel_check_true
private theorem target87201 : target (flat 87201) = 35364 := of_decide_eq_true (by kernel_check_true)

private theorem move87202 : moveTest 87202 = true := by kernel_check_true
private theorem target87202 : target (flat 87202) = 35395 := of_decide_eq_true (by kernel_check_true)

private theorem move87203 : moveTest 87203 = true := by kernel_check_true
private theorem target87203 : target (flat 87203) = 35397 := of_decide_eq_true (by kernel_check_true)

private theorem move87204 : moveTest 87204 = true := by kernel_check_true
private theorem target87204 : target (flat 87204) = 35344 := of_decide_eq_true (by kernel_check_true)

private theorem move87205 : moveTest 87205 = true := by kernel_check_true
private theorem target87205 : target (flat 87205) = 35389 := of_decide_eq_true (by kernel_check_true)

private theorem move87206 : moveTest 87206 = true := by kernel_check_true
private theorem target87206 : target (flat 87206) = 35392 := of_decide_eq_true (by kernel_check_true)

private theorem move87207 : moveTest 87207 = true := by kernel_check_true
private theorem target87207 : target (flat 87207) = 35366 := of_decide_eq_true (by kernel_check_true)

private theorem move87208 : moveTest 87208 = true := by kernel_check_true
private theorem target87208 : target (flat 87208) = 35394 := of_decide_eq_true (by kernel_check_true)

private theorem move87209 : moveTest 87209 = true := by kernel_check_true
private theorem target87209 : target (flat 87209) = 35389 := of_decide_eq_true (by kernel_check_true)

private theorem move87210 : moveTest 87210 = true := by kernel_check_true
private theorem target87210 : target (flat 87210) = 35379 := of_decide_eq_true (by kernel_check_true)

private theorem move87211 : moveTest 87211 = true := by kernel_check_true
private theorem target87211 : target (flat 87211) = 35396 := of_decide_eq_true (by kernel_check_true)

private theorem move87212 : moveTest 87212 = true := by kernel_check_true
private theorem target87212 : target (flat 87212) = 35393 := of_decide_eq_true (by kernel_check_true)

private theorem move87213 : moveTest 87213 = true := by kernel_check_true
private theorem target87213 : target (flat 87213) = 35343 := of_decide_eq_true (by kernel_check_true)

private theorem move87214 : moveTest 87214 = true := by kernel_check_true
private theorem target87214 : target (flat 87214) = 35376 := of_decide_eq_true (by kernel_check_true)

private theorem move87215 : moveTest 87215 = true := by kernel_check_true
private theorem target87215 : target (flat 87215) = 35363 := of_decide_eq_true (by kernel_check_true)

private theorem move87216 : moveTest 87216 = true := by kernel_check_true
private theorem target87216 : target (flat 87216) = 35365 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 87201 ≤ a) (hi : a < 87217) :
    CheckedAddress a := by
  have choice : a = 87201 ∨ a = 87202 ∨ a = 87203 ∨ a = 87204 ∨ a = 87205 ∨ a = 87206 ∨ a = 87207 ∨ a = 87208 ∨ a = 87209 ∨ a = 87210 ∨ a = 87211 ∨ a = 87212 ∨ a = 87213 ∨ a = 87214 ∨ a = 87215 ∨ a = 87216 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87201]
    exact ⟨move87201, price35364⟩
  · unfold CheckedAddress
    rw [target87202]
    exact ⟨move87202, price35395⟩
  · unfold CheckedAddress
    rw [target87203]
    exact ⟨move87203, price35397⟩
  · unfold CheckedAddress
    rw [target87204]
    exact ⟨move87204, price35344⟩
  · unfold CheckedAddress
    rw [target87205]
    exact ⟨move87205, price35389⟩
  · unfold CheckedAddress
    rw [target87206]
    exact ⟨move87206, price35392⟩
  · unfold CheckedAddress
    rw [target87207]
    exact ⟨move87207, price35366⟩
  · unfold CheckedAddress
    rw [target87208]
    exact ⟨move87208, price35394⟩
  · unfold CheckedAddress
    rw [target87209]
    exact ⟨move87209, price35389⟩
  · unfold CheckedAddress
    rw [target87210]
    exact ⟨move87210, price35379⟩
  · unfold CheckedAddress
    rw [target87211]
    exact ⟨move87211, price35396⟩
  · unfold CheckedAddress
    rw [target87212]
    exact ⟨move87212, price35393⟩
  · unfold CheckedAddress
    rw [target87213]
    exact ⟨move87213, price35343⟩
  · unfold CheckedAddress
    rw [target87214]
    exact ⟨move87214, price35376⟩
  · unfold CheckedAddress
    rw [target87215]
    exact ⟨move87215, price35363⟩
  · unfold CheckedAddress
    rw [target87216]
    exact ⟨move87216, price35365⟩

end Levine.RankThreeLowCharts.Chart624
