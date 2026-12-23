import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74283 : moveTest 74283 = true := by kernel_check_true
private theorem target74283 : target (flat 74283) = 27704 := of_decide_eq_true (by kernel_check_true)

private theorem move74284 : moveTest 74284 = true := by kernel_check_true
private theorem target74284 : target (flat 74284) = 27716 := of_decide_eq_true (by kernel_check_true)

private theorem move74285 : moveTest 74285 = true := by kernel_check_true
private theorem target74285 : target (flat 74285) = 27718 := of_decide_eq_true (by kernel_check_true)

private theorem move74286 : moveTest 74286 = true := by kernel_check_true
private theorem target74286 : target (flat 74286) = 27708 := of_decide_eq_true (by kernel_check_true)

private theorem move74287 : moveTest 74287 = true := by kernel_check_true
private theorem target74287 : target (flat 74287) = 27737 := of_decide_eq_true (by kernel_check_true)

private theorem move74288 : moveTest 74288 = true := by kernel_check_true
private theorem target74288 : target (flat 74288) = 27728 := of_decide_eq_true (by kernel_check_true)

private theorem move74289 : moveTest 74289 = true := by kernel_check_true
private theorem target74289 : target (flat 74289) = 27724 := of_decide_eq_true (by kernel_check_true)

private theorem move74290 : moveTest 74290 = true := by kernel_check_true
private theorem target74290 : target (flat 74290) = 27716 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 74283 ≤ a) (hi : a < 74291) :
    CheckedAddress a := by
  have choice : a = 74283 ∨ a = 74284 ∨ a = 74285 ∨ a = 74286 ∨ a = 74287 ∨ a = 74288 ∨ a = 74289 ∨ a = 74290 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74283]
    exact ⟨move74283, price27704⟩
  · unfold CheckedAddress
    rw [target74284]
    exact ⟨move74284, price27716⟩
  · unfold CheckedAddress
    rw [target74285]
    exact ⟨move74285, price27718⟩
  · unfold CheckedAddress
    rw [target74286]
    exact ⟨move74286, price27708⟩
  · unfold CheckedAddress
    rw [target74287]
    exact ⟨move74287, price27737⟩
  · unfold CheckedAddress
    rw [target74288]
    exact ⟨move74288, price27728⟩
  · unfold CheckedAddress
    rw [target74289]
    exact ⟨move74289, price27724⟩
  · unfold CheckedAddress
    rw [target74290]
    exact ⟨move74290, price27716⟩

end Levine.RankThreeLowCharts.Chart462
