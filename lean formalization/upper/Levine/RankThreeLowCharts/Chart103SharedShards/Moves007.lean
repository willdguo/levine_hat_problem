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

private theorem move34234 : moveTest 34234 = true := by kernel_check_true
private theorem target34234 : target (flat 34234) = 10878 := of_decide_eq_true (by kernel_check_true)

private theorem move34235 : moveTest 34235 = true := by kernel_check_true
private theorem target34235 : target (flat 34235) = 10878 := of_decide_eq_true (by kernel_check_true)

private theorem move34236 : moveTest 34236 = true := by kernel_check_true
private theorem target34236 : target (flat 34236) = 10928 := of_decide_eq_true (by kernel_check_true)

private theorem move34237 : moveTest 34237 = true := by kernel_check_true
private theorem target34237 : target (flat 34237) = 10907 := of_decide_eq_true (by kernel_check_true)

private theorem move34238 : moveTest 34238 = true := by kernel_check_true
private theorem target34238 : target (flat 34238) = 10907 := of_decide_eq_true (by kernel_check_true)

private theorem move34239 : moveTest 34239 = true := by kernel_check_true
private theorem target34239 : target (flat 34239) = 10846 := of_decide_eq_true (by kernel_check_true)

private theorem move34240 : moveTest 34240 = true := by kernel_check_true
private theorem target34240 : target (flat 34240) = 10850 := of_decide_eq_true (by kernel_check_true)

private theorem move34241 : moveTest 34241 = true := by kernel_check_true
private theorem target34241 : target (flat 34241) = 10850 := of_decide_eq_true (by kernel_check_true)

private theorem move34242 : moveTest 34242 = true := by kernel_check_true
private theorem target34242 : target (flat 34242) = 10871 := of_decide_eq_true (by kernel_check_true)

private theorem move34243 : moveTest 34243 = true := by kernel_check_true
private theorem target34243 : target (flat 34243) = 10860 := of_decide_eq_true (by kernel_check_true)

private theorem move34244 : moveTest 34244 = true := by kernel_check_true
private theorem target34244 : target (flat 34244) = 10880 := of_decide_eq_true (by kernel_check_true)

private theorem move34245 : moveTest 34245 = true := by kernel_check_true
private theorem target34245 : target (flat 34245) = 10860 := of_decide_eq_true (by kernel_check_true)

private theorem move34246 : moveTest 34246 = true := by kernel_check_true
private theorem target34246 : target (flat 34246) = 10880 := of_decide_eq_true (by kernel_check_true)

private theorem move34247 : moveTest 34247 = true := by kernel_check_true
private theorem target34247 : target (flat 34247) = 10879 := of_decide_eq_true (by kernel_check_true)

private theorem move34248 : moveTest 34248 = true := by kernel_check_true
private theorem target34248 : target (flat 34248) = 10879 := of_decide_eq_true (by kernel_check_true)

private theorem move34249 : moveTest 34249 = true := by kernel_check_true
private theorem target34249 : target (flat 34249) = 10929 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 34234 ≤ a) (hi : a < 34250) :
    CheckedAddress a := by
  have choice : a = 34234 ∨ a = 34235 ∨ a = 34236 ∨ a = 34237 ∨ a = 34238 ∨ a = 34239 ∨ a = 34240 ∨ a = 34241 ∨ a = 34242 ∨ a = 34243 ∨ a = 34244 ∨ a = 34245 ∨ a = 34246 ∨ a = 34247 ∨ a = 34248 ∨ a = 34249 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34234]
    exact ⟨move34234, price10878⟩
  · unfold CheckedAddress
    rw [target34235]
    exact ⟨move34235, price10878⟩
  · unfold CheckedAddress
    rw [target34236]
    exact ⟨move34236, price10928⟩
  · unfold CheckedAddress
    rw [target34237]
    exact ⟨move34237, price10907⟩
  · unfold CheckedAddress
    rw [target34238]
    exact ⟨move34238, price10907⟩
  · unfold CheckedAddress
    rw [target34239]
    exact ⟨move34239, price10846⟩
  · unfold CheckedAddress
    rw [target34240]
    exact ⟨move34240, price10850⟩
  · unfold CheckedAddress
    rw [target34241]
    exact ⟨move34241, price10850⟩
  · unfold CheckedAddress
    rw [target34242]
    exact ⟨move34242, price10871⟩
  · unfold CheckedAddress
    rw [target34243]
    exact ⟨move34243, price10860⟩
  · unfold CheckedAddress
    rw [target34244]
    exact ⟨move34244, price10880⟩
  · unfold CheckedAddress
    rw [target34245]
    exact ⟨move34245, price10860⟩
  · unfold CheckedAddress
    rw [target34246]
    exact ⟨move34246, price10880⟩
  · unfold CheckedAddress
    rw [target34247]
    exact ⟨move34247, price10879⟩
  · unfold CheckedAddress
    rw [target34248]
    exact ⟨move34248, price10879⟩
  · unfold CheckedAddress
    rw [target34249]
    exact ⟨move34249, price10929⟩

end Levine.RankThreeLowCharts.Chart103
