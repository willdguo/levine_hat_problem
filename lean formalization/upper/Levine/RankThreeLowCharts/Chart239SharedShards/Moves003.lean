import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48440 : moveTest 48440 = true := by kernel_check_true
private theorem target48440 : target (flat 48440) = 17008 := of_decide_eq_true (by kernel_check_true)

private theorem move48441 : moveTest 48441 = true := by kernel_check_true
private theorem target48441 : target (flat 48441) = 16951 := of_decide_eq_true (by kernel_check_true)

private theorem move48442 : moveTest 48442 = true := by kernel_check_true
private theorem target48442 : target (flat 48442) = 16988 := of_decide_eq_true (by kernel_check_true)

private theorem move48443 : moveTest 48443 = true := by kernel_check_true
private theorem target48443 : target (flat 48443) = 16965 := of_decide_eq_true (by kernel_check_true)

private theorem move48444 : moveTest 48444 = true := by kernel_check_true
private theorem target48444 : target (flat 48444) = 17009 := of_decide_eq_true (by kernel_check_true)

private theorem move48445 : moveTest 48445 = true := by kernel_check_true
private theorem target48445 : target (flat 48445) = 17002 := of_decide_eq_true (by kernel_check_true)

private theorem move48446 : moveTest 48446 = true := by kernel_check_true
private theorem target48446 : target (flat 48446) = 16971 := of_decide_eq_true (by kernel_check_true)

private theorem move48447 : moveTest 48447 = true := by kernel_check_true
private theorem target48447 : target (flat 48447) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48448 : moveTest 48448 = true := by kernel_check_true
private theorem target48448 : target (flat 48448) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48449 : moveTest 48449 = true := by kernel_check_true
private theorem target48449 : target (flat 48449) = 16946 := of_decide_eq_true (by kernel_check_true)

private theorem move48450 : moveTest 48450 = true := by kernel_check_true
private theorem target48450 : target (flat 48450) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48451 : moveTest 48451 = true := by kernel_check_true
private theorem target48451 : target (flat 48451) = 16933 := of_decide_eq_true (by kernel_check_true)

private theorem move48452 : moveTest 48452 = true := by kernel_check_true
private theorem target48452 : target (flat 48452) = 16947 := of_decide_eq_true (by kernel_check_true)

private theorem move48453 : moveTest 48453 = true := by kernel_check_true
private theorem target48453 : target (flat 48453) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48454 : moveTest 48454 = true := by kernel_check_true
private theorem target48454 : target (flat 48454) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48455 : moveTest 48455 = true := by kernel_check_true
private theorem target48455 : target (flat 48455) = 16945 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 48440 ≤ a) (hi : a < 48456) :
    CheckedAddress a := by
  have choice : a = 48440 ∨ a = 48441 ∨ a = 48442 ∨ a = 48443 ∨ a = 48444 ∨ a = 48445 ∨ a = 48446 ∨ a = 48447 ∨ a = 48448 ∨ a = 48449 ∨ a = 48450 ∨ a = 48451 ∨ a = 48452 ∨ a = 48453 ∨ a = 48454 ∨ a = 48455 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48440]
    exact ⟨move48440, price17008⟩
  · unfold CheckedAddress
    rw [target48441]
    exact ⟨move48441, price16951⟩
  · unfold CheckedAddress
    rw [target48442]
    exact ⟨move48442, price16988⟩
  · unfold CheckedAddress
    rw [target48443]
    exact ⟨move48443, price16965⟩
  · unfold CheckedAddress
    rw [target48444]
    exact ⟨move48444, price17009⟩
  · unfold CheckedAddress
    rw [target48445]
    exact ⟨move48445, price17002⟩
  · unfold CheckedAddress
    rw [target48446]
    exact ⟨move48446, price16971⟩
  · unfold CheckedAddress
    rw [target48447]
    exact ⟨move48447, price16962⟩
  · unfold CheckedAddress
    rw [target48448]
    exact ⟨move48448, price16960⟩
  · unfold CheckedAddress
    rw [target48449]
    exact ⟨move48449, price16946⟩
  · unfold CheckedAddress
    rw [target48450]
    exact ⟨move48450, price16961⟩
  · unfold CheckedAddress
    rw [target48451]
    exact ⟨move48451, price16933⟩
  · unfold CheckedAddress
    rw [target48452]
    exact ⟨move48452, price16947⟩
  · unfold CheckedAddress
    rw [target48453]
    exact ⟨move48453, price16961⟩
  · unfold CheckedAddress
    rw [target48454]
    exact ⟨move48454, price16960⟩
  · unfold CheckedAddress
    rw [target48455]
    exact ⟨move48455, price16945⟩

end Levine.RankThreeLowCharts.Chart239
