import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27273 : moveTest 27273 = true := by kernel_check_true
private theorem target27273 : target (flat 27273) = 6493 := of_decide_eq_true (by kernel_check_true)

private theorem move27274 : moveTest 27274 = true := by kernel_check_true
private theorem target27274 : target (flat 27274) = 6536 := of_decide_eq_true (by kernel_check_true)

private theorem move27275 : moveTest 27275 = true := by kernel_check_true
private theorem target27275 : target (flat 27275) = 6484 := of_decide_eq_true (by kernel_check_true)

private theorem move27276 : moveTest 27276 = true := by kernel_check_true
private theorem target27276 : target (flat 27276) = 6529 := of_decide_eq_true (by kernel_check_true)

private theorem move27277 : moveTest 27277 = true := by kernel_check_true
private theorem target27277 : target (flat 27277) = 6483 := of_decide_eq_true (by kernel_check_true)

private theorem move27278 : moveTest 27278 = true := by kernel_check_true
private theorem target27278 : target (flat 27278) = 6528 := of_decide_eq_true (by kernel_check_true)

private theorem move27279 : moveTest 27279 = true := by kernel_check_true
private theorem target27279 : target (flat 27279) = 6474 := of_decide_eq_true (by kernel_check_true)

private theorem move27280 : moveTest 27280 = true := by kernel_check_true
private theorem target27280 : target (flat 27280) = 6519 := of_decide_eq_true (by kernel_check_true)

private theorem move27281 : moveTest 27281 = true := by kernel_check_true
private theorem target27281 : target (flat 27281) = 6495 := of_decide_eq_true (by kernel_check_true)

private theorem move27282 : moveTest 27282 = true := by kernel_check_true
private theorem target27282 : target (flat 27282) = 6486 := of_decide_eq_true (by kernel_check_true)

private theorem move27283 : moveTest 27283 = true := by kernel_check_true
private theorem target27283 : target (flat 27283) = 6531 := of_decide_eq_true (by kernel_check_true)

private theorem move27284 : moveTest 27284 = true := by kernel_check_true
private theorem target27284 : target (flat 27284) = 6485 := of_decide_eq_true (by kernel_check_true)

private theorem move27285 : moveTest 27285 = true := by kernel_check_true
private theorem target27285 : target (flat 27285) = 6530 := of_decide_eq_true (by kernel_check_true)

private theorem move27286 : moveTest 27286 = true := by kernel_check_true
private theorem target27286 : target (flat 27286) = 6475 := of_decide_eq_true (by kernel_check_true)

private theorem move27287 : moveTest 27287 = true := by kernel_check_true
private theorem target27287 : target (flat 27287) = 6520 := of_decide_eq_true (by kernel_check_true)

private theorem move27288 : moveTest 27288 = true := by kernel_check_true
private theorem target27288 : target (flat 27288) = 6496 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 27273 ≤ a) (hi : a < 27289) :
    CheckedAddress a := by
  have choice : a = 27273 ∨ a = 27274 ∨ a = 27275 ∨ a = 27276 ∨ a = 27277 ∨ a = 27278 ∨ a = 27279 ∨ a = 27280 ∨ a = 27281 ∨ a = 27282 ∨ a = 27283 ∨ a = 27284 ∨ a = 27285 ∨ a = 27286 ∨ a = 27287 ∨ a = 27288 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27273]
    exact ⟨move27273, price6493⟩
  · unfold CheckedAddress
    rw [target27274]
    exact ⟨move27274, price6536⟩
  · unfold CheckedAddress
    rw [target27275]
    exact ⟨move27275, price6484⟩
  · unfold CheckedAddress
    rw [target27276]
    exact ⟨move27276, price6529⟩
  · unfold CheckedAddress
    rw [target27277]
    exact ⟨move27277, price6483⟩
  · unfold CheckedAddress
    rw [target27278]
    exact ⟨move27278, price6528⟩
  · unfold CheckedAddress
    rw [target27279]
    exact ⟨move27279, price6474⟩
  · unfold CheckedAddress
    rw [target27280]
    exact ⟨move27280, price6519⟩
  · unfold CheckedAddress
    rw [target27281]
    exact ⟨move27281, price6495⟩
  · unfold CheckedAddress
    rw [target27282]
    exact ⟨move27282, price6486⟩
  · unfold CheckedAddress
    rw [target27283]
    exact ⟨move27283, price6531⟩
  · unfold CheckedAddress
    rw [target27284]
    exact ⟨move27284, price6485⟩
  · unfold CheckedAddress
    rw [target27285]
    exact ⟨move27285, price6530⟩
  · unfold CheckedAddress
    rw [target27286]
    exact ⟨move27286, price6475⟩
  · unfold CheckedAddress
    rw [target27287]
    exact ⟨move27287, price6520⟩
  · unfold CheckedAddress
    rw [target27288]
    exact ⟨move27288, price6496⟩

end Levine.RankThreeLowCharts.Chart61
