import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48472 : moveTest 48472 = true := by kernel_check_true
private theorem target48472 : target (flat 48472) = 16972 := of_decide_eq_true (by kernel_check_true)

private theorem move48473 : moveTest 48473 = true := by kernel_check_true
private theorem target48473 : target (flat 48473) = 16954 := of_decide_eq_true (by kernel_check_true)

private theorem move48474 : moveTest 48474 = true := by kernel_check_true
private theorem target48474 : target (flat 48474) = 16994 := of_decide_eq_true (by kernel_check_true)

private theorem move48475 : moveTest 48475 = true := by kernel_check_true
private theorem target48475 : target (flat 48475) = 17008 := of_decide_eq_true (by kernel_check_true)

private theorem move48476 : moveTest 48476 = true := by kernel_check_true
private theorem target48476 : target (flat 48476) = 17010 := of_decide_eq_true (by kernel_check_true)

private theorem move48477 : moveTest 48477 = true := by kernel_check_true
private theorem target48477 : target (flat 48477) = 16992 := of_decide_eq_true (by kernel_check_true)

private theorem move48478 : moveTest 48478 = true := by kernel_check_true
private theorem target48478 : target (flat 48478) = 16953 := of_decide_eq_true (by kernel_check_true)

private theorem move48479 : moveTest 48479 = true := by kernel_check_true
private theorem target48479 : target (flat 48479) = 16992 := of_decide_eq_true (by kernel_check_true)

private theorem move48480 : moveTest 48480 = true := by kernel_check_true
private theorem target48480 : target (flat 48480) = 16944 := of_decide_eq_true (by kernel_check_true)

private theorem move48481 : moveTest 48481 = true := by kernel_check_true
private theorem target48481 : target (flat 48481) = 16939 := of_decide_eq_true (by kernel_check_true)

private theorem move48482 : moveTest 48482 = true := by kernel_check_true
private theorem target48482 : target (flat 48482) = 16932 := of_decide_eq_true (by kernel_check_true)

private theorem move48483 : moveTest 48483 = true := by kernel_check_true
private theorem target48483 : target (flat 48483) = 16944 := of_decide_eq_true (by kernel_check_true)

private theorem move48484 : moveTest 48484 = true := by kernel_check_true
private theorem target48484 : target (flat 48484) = 16982 := of_decide_eq_true (by kernel_check_true)

private theorem move48485 : moveTest 48485 = true := by kernel_check_true
private theorem target48485 : target (flat 48485) = 16958 := of_decide_eq_true (by kernel_check_true)

private theorem move48486 : moveTest 48486 = true := by kernel_check_true
private theorem target48486 : target (flat 48486) = 16998 := of_decide_eq_true (by kernel_check_true)

private theorem move48487 : moveTest 48487 = true := by kernel_check_true
private theorem target48487 : target (flat 48487) = 16998 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 48472 ≤ a) (hi : a < 48488) :
    CheckedAddress a := by
  have choice : a = 48472 ∨ a = 48473 ∨ a = 48474 ∨ a = 48475 ∨ a = 48476 ∨ a = 48477 ∨ a = 48478 ∨ a = 48479 ∨ a = 48480 ∨ a = 48481 ∨ a = 48482 ∨ a = 48483 ∨ a = 48484 ∨ a = 48485 ∨ a = 48486 ∨ a = 48487 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48472]
    exact ⟨move48472, price16972⟩
  · unfold CheckedAddress
    rw [target48473]
    exact ⟨move48473, price16954⟩
  · unfold CheckedAddress
    rw [target48474]
    exact ⟨move48474, price16994⟩
  · unfold CheckedAddress
    rw [target48475]
    exact ⟨move48475, price17008⟩
  · unfold CheckedAddress
    rw [target48476]
    exact ⟨move48476, price17010⟩
  · unfold CheckedAddress
    rw [target48477]
    exact ⟨move48477, price16992⟩
  · unfold CheckedAddress
    rw [target48478]
    exact ⟨move48478, price16953⟩
  · unfold CheckedAddress
    rw [target48479]
    exact ⟨move48479, price16992⟩
  · unfold CheckedAddress
    rw [target48480]
    exact ⟨move48480, price16944⟩
  · unfold CheckedAddress
    rw [target48481]
    exact ⟨move48481, price16939⟩
  · unfold CheckedAddress
    rw [target48482]
    exact ⟨move48482, price16932⟩
  · unfold CheckedAddress
    rw [target48483]
    exact ⟨move48483, price16944⟩
  · unfold CheckedAddress
    rw [target48484]
    exact ⟨move48484, price16982⟩
  · unfold CheckedAddress
    rw [target48485]
    exact ⟨move48485, price16958⟩
  · unfold CheckedAddress
    rw [target48486]
    exact ⟨move48486, price16998⟩
  · unfold CheckedAddress
    rw [target48487]
    exact ⟨move48487, price16998⟩

end Levine.RankThreeLowCharts.Chart239
