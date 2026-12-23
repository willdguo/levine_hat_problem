import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34250 : moveTest 34250 = true := by kernel_check_true
private theorem target34250 : target (flat 34250) = 10929 := of_decide_eq_true (by kernel_check_true)

private theorem move34251 : moveTest 34251 = true := by kernel_check_true
private theorem target34251 : target (flat 34251) = 10908 := of_decide_eq_true (by kernel_check_true)

private theorem move34252 : moveTest 34252 = true := by kernel_check_true
private theorem target34252 : target (flat 34252) = 10859 := of_decide_eq_true (by kernel_check_true)

private theorem move34253 : moveTest 34253 = true := by kernel_check_true
private theorem target34253 : target (flat 34253) = 10878 := of_decide_eq_true (by kernel_check_true)

private theorem move34254 : moveTest 34254 = true := by kernel_check_true
private theorem target34254 : target (flat 34254) = 10878 := of_decide_eq_true (by kernel_check_true)

private theorem move34255 : moveTest 34255 = true := by kernel_check_true
private theorem target34255 : target (flat 34255) = 10928 := of_decide_eq_true (by kernel_check_true)

private theorem move34256 : moveTest 34256 = true := by kernel_check_true
private theorem target34256 : target (flat 34256) = 10907 := of_decide_eq_true (by kernel_check_true)

private theorem move34257 : moveTest 34257 = true := by kernel_check_true
private theorem target34257 : target (flat 34257) = 10907 := of_decide_eq_true (by kernel_check_true)

private theorem move34258 : moveTest 34258 = true := by kernel_check_true
private theorem target34258 : target (flat 34258) = 10846 := of_decide_eq_true (by kernel_check_true)

private theorem move34259 : moveTest 34259 = true := by kernel_check_true
private theorem target34259 : target (flat 34259) = 10850 := of_decide_eq_true (by kernel_check_true)

private theorem move34260 : moveTest 34260 = true := by kernel_check_true
private theorem target34260 : target (flat 34260) = 10850 := of_decide_eq_true (by kernel_check_true)

private theorem move34261 : moveTest 34261 = true := by kernel_check_true
private theorem target34261 : target (flat 34261) = 10871 := of_decide_eq_true (by kernel_check_true)

private theorem move34262 : moveTest 34262 = true := by kernel_check_true
private theorem target34262 : target (flat 34262) = 10860 := of_decide_eq_true (by kernel_check_true)

private theorem move34263 : moveTest 34263 = true := by kernel_check_true
private theorem target34263 : target (flat 34263) = 10880 := of_decide_eq_true (by kernel_check_true)

private theorem move34264 : moveTest 34264 = true := by kernel_check_true
private theorem target34264 : target (flat 34264) = 10860 := of_decide_eq_true (by kernel_check_true)

private theorem move34265 : moveTest 34265 = true := by kernel_check_true
private theorem target34265 : target (flat 34265) = 10880 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 34250 ≤ a) (hi : a < 34266) :
    CheckedAddress a := by
  have choice : a = 34250 ∨ a = 34251 ∨ a = 34252 ∨ a = 34253 ∨ a = 34254 ∨ a = 34255 ∨ a = 34256 ∨ a = 34257 ∨ a = 34258 ∨ a = 34259 ∨ a = 34260 ∨ a = 34261 ∨ a = 34262 ∨ a = 34263 ∨ a = 34264 ∨ a = 34265 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34250]
    exact ⟨move34250, price10929⟩
  · unfold CheckedAddress
    rw [target34251]
    exact ⟨move34251, price10908⟩
  · unfold CheckedAddress
    rw [target34252]
    exact ⟨move34252, price10859⟩
  · unfold CheckedAddress
    rw [target34253]
    exact ⟨move34253, price10878⟩
  · unfold CheckedAddress
    rw [target34254]
    exact ⟨move34254, price10878⟩
  · unfold CheckedAddress
    rw [target34255]
    exact ⟨move34255, price10928⟩
  · unfold CheckedAddress
    rw [target34256]
    exact ⟨move34256, price10907⟩
  · unfold CheckedAddress
    rw [target34257]
    exact ⟨move34257, price10907⟩
  · unfold CheckedAddress
    rw [target34258]
    exact ⟨move34258, price10846⟩
  · unfold CheckedAddress
    rw [target34259]
    exact ⟨move34259, price10850⟩
  · unfold CheckedAddress
    rw [target34260]
    exact ⟨move34260, price10850⟩
  · unfold CheckedAddress
    rw [target34261]
    exact ⟨move34261, price10871⟩
  · unfold CheckedAddress
    rw [target34262]
    exact ⟨move34262, price10860⟩
  · unfold CheckedAddress
    rw [target34263]
    exact ⟨move34263, price10880⟩
  · unfold CheckedAddress
    rw [target34264]
    exact ⟨move34264, price10860⟩
  · unfold CheckedAddress
    rw [target34265]
    exact ⟨move34265, price10880⟩

end Levine.RankThreeLowCharts.Chart103
