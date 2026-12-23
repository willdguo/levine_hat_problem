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

private theorem move87153 : moveTest 87153 = true := by kernel_check_true
private theorem target87153 : target (flat 87153) = 35398 := of_decide_eq_true (by kernel_check_true)

private theorem move87154 : moveTest 87154 = true := by kernel_check_true
private theorem target87154 : target (flat 87154) = 35390 := of_decide_eq_true (by kernel_check_true)

private theorem move87155 : moveTest 87155 = true := by kernel_check_true
private theorem target87155 : target (flat 87155) = 35388 := of_decide_eq_true (by kernel_check_true)

private theorem move87156 : moveTest 87156 = true := by kernel_check_true
private theorem target87156 : target (flat 87156) = 35379 := of_decide_eq_true (by kernel_check_true)

private theorem move87157 : moveTest 87157 = true := by kernel_check_true
private theorem target87157 : target (flat 87157) = 35396 := of_decide_eq_true (by kernel_check_true)

private theorem move87158 : moveTest 87158 = true := by kernel_check_true
private theorem target87158 : target (flat 87158) = 35393 := of_decide_eq_true (by kernel_check_true)

private theorem move87159 : moveTest 87159 = true := by kernel_check_true
private theorem target87159 : target (flat 87159) = 35366 := of_decide_eq_true (by kernel_check_true)

private theorem move87160 : moveTest 87160 = true := by kernel_check_true
private theorem target87160 : target (flat 87160) = 35394 := of_decide_eq_true (by kernel_check_true)

private theorem move87161 : moveTest 87161 = true := by kernel_check_true
private theorem target87161 : target (flat 87161) = 35389 := of_decide_eq_true (by kernel_check_true)

private theorem move87162 : moveTest 87162 = true := by kernel_check_true
private theorem target87162 : target (flat 87162) = 35397 := of_decide_eq_true (by kernel_check_true)

private theorem move87163 : moveTest 87163 = true := by kernel_check_true
private theorem target87163 : target (flat 87163) = 35344 := of_decide_eq_true (by kernel_check_true)

private theorem move87164 : moveTest 87164 = true := by kernel_check_true
private theorem target87164 : target (flat 87164) = 35380 := of_decide_eq_true (by kernel_check_true)

private theorem move87165 : moveTest 87165 = true := by kernel_check_true
private theorem target87165 : target (flat 87165) = 35364 := of_decide_eq_true (by kernel_check_true)

private theorem move87166 : moveTest 87166 = true := by kernel_check_true
private theorem target87166 : target (flat 87166) = 35395 := of_decide_eq_true (by kernel_check_true)

private theorem move87167 : moveTest 87167 = true := by kernel_check_true
private theorem target87167 : target (flat 87167) = 35392 := of_decide_eq_true (by kernel_check_true)

private theorem move87168 : moveTest 87168 = true := by kernel_check_true
private theorem target87168 : target (flat 87168) = 35394 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 87153 ≤ a) (hi : a < 87169) :
    CheckedAddress a := by
  have choice : a = 87153 ∨ a = 87154 ∨ a = 87155 ∨ a = 87156 ∨ a = 87157 ∨ a = 87158 ∨ a = 87159 ∨ a = 87160 ∨ a = 87161 ∨ a = 87162 ∨ a = 87163 ∨ a = 87164 ∨ a = 87165 ∨ a = 87166 ∨ a = 87167 ∨ a = 87168 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87153]
    exact ⟨move87153, price35398⟩
  · unfold CheckedAddress
    rw [target87154]
    exact ⟨move87154, price35390⟩
  · unfold CheckedAddress
    rw [target87155]
    exact ⟨move87155, price35388⟩
  · unfold CheckedAddress
    rw [target87156]
    exact ⟨move87156, price35379⟩
  · unfold CheckedAddress
    rw [target87157]
    exact ⟨move87157, price35396⟩
  · unfold CheckedAddress
    rw [target87158]
    exact ⟨move87158, price35393⟩
  · unfold CheckedAddress
    rw [target87159]
    exact ⟨move87159, price35366⟩
  · unfold CheckedAddress
    rw [target87160]
    exact ⟨move87160, price35394⟩
  · unfold CheckedAddress
    rw [target87161]
    exact ⟨move87161, price35389⟩
  · unfold CheckedAddress
    rw [target87162]
    exact ⟨move87162, price35397⟩
  · unfold CheckedAddress
    rw [target87163]
    exact ⟨move87163, price35344⟩
  · unfold CheckedAddress
    rw [target87164]
    exact ⟨move87164, price35380⟩
  · unfold CheckedAddress
    rw [target87165]
    exact ⟨move87165, price35364⟩
  · unfold CheckedAddress
    rw [target87166]
    exact ⟨move87166, price35395⟩
  · unfold CheckedAddress
    rw [target87167]
    exact ⟨move87167, price35392⟩
  · unfold CheckedAddress
    rw [target87168]
    exact ⟨move87168, price35394⟩

end Levine.RankThreeLowCharts.Chart624
