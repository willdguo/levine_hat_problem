import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101255 : moveTest 101255 = true := by kernel_check_true
private theorem target101255 : target (flat 101255) = 43578 := of_decide_eq_true (by kernel_check_true)

private theorem move101256 : moveTest 101256 = true := by kernel_check_true
private theorem target101256 : target (flat 101256) = 43585 := of_decide_eq_true (by kernel_check_true)

private theorem move101257 : moveTest 101257 = true := by kernel_check_true
private theorem target101257 : target (flat 101257) = 43585 := of_decide_eq_true (by kernel_check_true)

private theorem move101258 : moveTest 101258 = true := by kernel_check_true
private theorem target101258 : target (flat 101258) = 43602 := of_decide_eq_true (by kernel_check_true)

private theorem move101259 : moveTest 101259 = true := by kernel_check_true
private theorem target101259 : target (flat 101259) = 43602 := of_decide_eq_true (by kernel_check_true)

private theorem move101260 : moveTest 101260 = true := by kernel_check_true
private theorem target101260 : target (flat 101260) = 43589 := of_decide_eq_true (by kernel_check_true)

private theorem move101261 : moveTest 101261 = true := by kernel_check_true
private theorem target101261 : target (flat 101261) = 43616 := of_decide_eq_true (by kernel_check_true)

private theorem move101262 : moveTest 101262 = true := by kernel_check_true
private theorem target101262 : target (flat 101262) = 43589 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 101255 ≤ a) (hi : a < 101263) :
    CheckedAddress a := by
  have choice : a = 101255 ∨ a = 101256 ∨ a = 101257 ∨ a = 101258 ∨ a = 101259 ∨ a = 101260 ∨ a = 101261 ∨ a = 101262 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101255]
    exact ⟨move101255, price43578⟩
  · unfold CheckedAddress
    rw [target101256]
    exact ⟨move101256, price43585⟩
  · unfold CheckedAddress
    rw [target101257]
    exact ⟨move101257, price43585⟩
  · unfold CheckedAddress
    rw [target101258]
    exact ⟨move101258, price43602⟩
  · unfold CheckedAddress
    rw [target101259]
    exact ⟨move101259, price43602⟩
  · unfold CheckedAddress
    rw [target101260]
    exact ⟨move101260, price43589⟩
  · unfold CheckedAddress
    rw [target101261]
    exact ⟨move101261, price43616⟩
  · unfold CheckedAddress
    rw [target101262]
    exact ⟨move101262, price43589⟩

end Levine.RankThreeLowCharts.Chart899
