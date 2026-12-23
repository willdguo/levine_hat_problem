import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67274 : moveTest 67274 = true := by kernel_check_true
private theorem target67274 : target (flat 67274) = 23739 := of_decide_eq_true (by kernel_check_true)

private theorem move67275 : moveTest 67275 = true := by kernel_check_true
private theorem target67275 : target (flat 67275) = 23764 := of_decide_eq_true (by kernel_check_true)

private theorem move67276 : moveTest 67276 = true := by kernel_check_true
private theorem target67276 : target (flat 67276) = 23785 := of_decide_eq_true (by kernel_check_true)

private theorem move67277 : moveTest 67277 = true := by kernel_check_true
private theorem target67277 : target (flat 67277) = 23774 := of_decide_eq_true (by kernel_check_true)

private theorem move67278 : moveTest 67278 = true := by kernel_check_true
private theorem target67278 : target (flat 67278) = 23750 := of_decide_eq_true (by kernel_check_true)

private theorem move67279 : moveTest 67279 = true := by kernel_check_true
private theorem target67279 : target (flat 67279) = 23765 := of_decide_eq_true (by kernel_check_true)

private theorem move67280 : moveTest 67280 = true := by kernel_check_true
private theorem target67280 : target (flat 67280) = 23739 := of_decide_eq_true (by kernel_check_true)

private theorem move67281 : moveTest 67281 = true := by kernel_check_true
private theorem target67281 : target (flat 67281) = 23774 := of_decide_eq_true (by kernel_check_true)

private theorem move67282 : moveTest 67282 = true := by kernel_check_true
private theorem target67282 : target (flat 67282) = 23764 := of_decide_eq_true (by kernel_check_true)

private theorem move67283 : moveTest 67283 = true := by kernel_check_true
private theorem target67283 : target (flat 67283) = 23785 := of_decide_eq_true (by kernel_check_true)

private theorem move67284 : moveTest 67284 = true := by kernel_check_true
private theorem target67284 : target (flat 67284) = 23749 := of_decide_eq_true (by kernel_check_true)

private theorem move67285 : moveTest 67285 = true := by kernel_check_true
private theorem target67285 : target (flat 67285) = 23771 := of_decide_eq_true (by kernel_check_true)

private theorem move67286 : moveTest 67286 = true := by kernel_check_true
private theorem target67286 : target (flat 67286) = 23742 := of_decide_eq_true (by kernel_check_true)

private theorem move67287 : moveTest 67287 = true := by kernel_check_true
private theorem target67287 : target (flat 67287) = 23770 := of_decide_eq_true (by kernel_check_true)

private theorem move67288 : moveTest 67288 = true := by kernel_check_true
private theorem target67288 : target (flat 67288) = 23777 := of_decide_eq_true (by kernel_check_true)

private theorem move67289 : moveTest 67289 = true := by kernel_check_true
private theorem target67289 : target (flat 67289) = 23749 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 67274 ≤ a) (hi : a < 67290) :
    CheckedAddress a := by
  have choice : a = 67274 ∨ a = 67275 ∨ a = 67276 ∨ a = 67277 ∨ a = 67278 ∨ a = 67279 ∨ a = 67280 ∨ a = 67281 ∨ a = 67282 ∨ a = 67283 ∨ a = 67284 ∨ a = 67285 ∨ a = 67286 ∨ a = 67287 ∨ a = 67288 ∨ a = 67289 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67274]
    exact ⟨move67274, price23739⟩
  · unfold CheckedAddress
    rw [target67275]
    exact ⟨move67275, price23764⟩
  · unfold CheckedAddress
    rw [target67276]
    exact ⟨move67276, price23785⟩
  · unfold CheckedAddress
    rw [target67277]
    exact ⟨move67277, price23774⟩
  · unfold CheckedAddress
    rw [target67278]
    exact ⟨move67278, price23750⟩
  · unfold CheckedAddress
    rw [target67279]
    exact ⟨move67279, price23765⟩
  · unfold CheckedAddress
    rw [target67280]
    exact ⟨move67280, price23739⟩
  · unfold CheckedAddress
    rw [target67281]
    exact ⟨move67281, price23774⟩
  · unfold CheckedAddress
    rw [target67282]
    exact ⟨move67282, price23764⟩
  · unfold CheckedAddress
    rw [target67283]
    exact ⟨move67283, price23785⟩
  · unfold CheckedAddress
    rw [target67284]
    exact ⟨move67284, price23749⟩
  · unfold CheckedAddress
    rw [target67285]
    exact ⟨move67285, price23771⟩
  · unfold CheckedAddress
    rw [target67286]
    exact ⟨move67286, price23742⟩
  · unfold CheckedAddress
    rw [target67287]
    exact ⟨move67287, price23770⟩
  · unfold CheckedAddress
    rw [target67288]
    exact ⟨move67288, price23777⟩
  · unfold CheckedAddress
    rw [target67289]
    exact ⟨move67289, price23749⟩

end Levine.RankThreeLowCharts.Chart405
