import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104272 : moveTest 104272 = true := by kernel_check_true
private theorem target104272 : target (flat 104272) = 44978 := of_decide_eq_true (by kernel_check_true)

private theorem move104273 : moveTest 104273 = true := by kernel_check_true
private theorem target104273 : target (flat 104273) = 45006 := of_decide_eq_true (by kernel_check_true)

private theorem move104274 : moveTest 104274 = true := by kernel_check_true
private theorem target104274 : target (flat 104274) = 45004 := of_decide_eq_true (by kernel_check_true)

private theorem move104275 : moveTest 104275 = true := by kernel_check_true
private theorem target104275 : target (flat 104275) = 44975 := of_decide_eq_true (by kernel_check_true)

private theorem move104276 : moveTest 104276 = true := by kernel_check_true
private theorem target104276 : target (flat 104276) = 44976 := of_decide_eq_true (by kernel_check_true)

private theorem move104277 : moveTest 104277 = true := by kernel_check_true
private theorem target104277 : target (flat 104277) = 44974 := of_decide_eq_true (by kernel_check_true)

private theorem move104278 : moveTest 104278 = true := by kernel_check_true
private theorem target104278 : target (flat 104278) = 45019 := of_decide_eq_true (by kernel_check_true)

private theorem move104279 : moveTest 104279 = true := by kernel_check_true
private theorem target104279 : target (flat 104279) = 45018 := of_decide_eq_true (by kernel_check_true)

private theorem move104280 : moveTest 104280 = true := by kernel_check_true
private theorem target104280 : target (flat 104280) = 45019 := of_decide_eq_true (by kernel_check_true)

private theorem move104281 : moveTest 104281 = true := by kernel_check_true
private theorem target104281 : target (flat 104281) = 44966 := of_decide_eq_true (by kernel_check_true)

private theorem move104282 : moveTest 104282 = true := by kernel_check_true
private theorem target104282 : target (flat 104282) = 44965 := of_decide_eq_true (by kernel_check_true)

private theorem move104283 : moveTest 104283 = true := by kernel_check_true
private theorem target104283 : target (flat 104283) = 44978 := of_decide_eq_true (by kernel_check_true)

private theorem move104284 : moveTest 104284 = true := by kernel_check_true
private theorem target104284 : target (flat 104284) = 45004 := of_decide_eq_true (by kernel_check_true)

private theorem move104285 : moveTest 104285 = true := by kernel_check_true
private theorem target104285 : target (flat 104285) = 45002 := of_decide_eq_true (by kernel_check_true)

private theorem move104286 : moveTest 104286 = true := by kernel_check_true
private theorem target104286 : target (flat 104286) = 45006 := of_decide_eq_true (by kernel_check_true)

private theorem move104287 : moveTest 104287 = true := by kernel_check_true
private theorem target104287 : target (flat 104287) = 44977 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 104272 ≤ a) (hi : a < 104288) :
    CheckedAddress a := by
  have choice : a = 104272 ∨ a = 104273 ∨ a = 104274 ∨ a = 104275 ∨ a = 104276 ∨ a = 104277 ∨ a = 104278 ∨ a = 104279 ∨ a = 104280 ∨ a = 104281 ∨ a = 104282 ∨ a = 104283 ∨ a = 104284 ∨ a = 104285 ∨ a = 104286 ∨ a = 104287 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104272]
    exact ⟨move104272, price44978⟩
  · unfold CheckedAddress
    rw [target104273]
    exact ⟨move104273, price45006⟩
  · unfold CheckedAddress
    rw [target104274]
    exact ⟨move104274, price45004⟩
  · unfold CheckedAddress
    rw [target104275]
    exact ⟨move104275, price44975⟩
  · unfold CheckedAddress
    rw [target104276]
    exact ⟨move104276, price44976⟩
  · unfold CheckedAddress
    rw [target104277]
    exact ⟨move104277, price44974⟩
  · unfold CheckedAddress
    rw [target104278]
    exact ⟨move104278, price45019⟩
  · unfold CheckedAddress
    rw [target104279]
    exact ⟨move104279, price45018⟩
  · unfold CheckedAddress
    rw [target104280]
    exact ⟨move104280, price45019⟩
  · unfold CheckedAddress
    rw [target104281]
    exact ⟨move104281, price44966⟩
  · unfold CheckedAddress
    rw [target104282]
    exact ⟨move104282, price44965⟩
  · unfold CheckedAddress
    rw [target104283]
    exact ⟨move104283, price44978⟩
  · unfold CheckedAddress
    rw [target104284]
    exact ⟨move104284, price45004⟩
  · unfold CheckedAddress
    rw [target104285]
    exact ⟨move104285, price45002⟩
  · unfold CheckedAddress
    rw [target104286]
    exact ⟨move104286, price45006⟩
  · unfold CheckedAddress
    rw [target104287]
    exact ⟨move104287, price44977⟩

end Levine.RankThreeLowCharts.Chart1018
