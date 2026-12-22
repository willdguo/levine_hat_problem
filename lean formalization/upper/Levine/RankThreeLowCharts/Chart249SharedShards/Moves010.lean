import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50323 : moveTest 50323 = true := by kernel_check_true
private theorem target50323 : target (flat 50323) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50324 : moveTest 50324 = true := by kernel_check_true
private theorem target50324 : target (flat 50324) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50325 : moveTest 50325 = true := by kernel_check_true
private theorem target50325 : target (flat 50325) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50326 : moveTest 50326 = true := by kernel_check_true
private theorem target50326 : target (flat 50326) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50327 : moveTest 50327 = true := by kernel_check_true
private theorem target50327 : target (flat 50327) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50328 : moveTest 50328 = true := by kernel_check_true
private theorem target50328 : target (flat 50328) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50329 : moveTest 50329 = true := by kernel_check_true
private theorem target50329 : target (flat 50329) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50330 : moveTest 50330 = true := by kernel_check_true
private theorem target50330 : target (flat 50330) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 50323 ≤ a) (hi : a < 50331) :
    CheckedAddress a := by
  have choice : a = 50323 ∨ a = 50324 ∨ a = 50325 ∨ a = 50326 ∨ a = 50327 ∨ a = 50328 ∨ a = 50329 ∨ a = 50330 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50323]
    exact ⟨move50323, price17132⟩
  · unfold CheckedAddress
    rw [target50324]
    exact ⟨move50324, price17136⟩
  · unfold CheckedAddress
    rw [target50325]
    exact ⟨move50325, price17136⟩
  · unfold CheckedAddress
    rw [target50326]
    exact ⟨move50326, price17136⟩
  · unfold CheckedAddress
    rw [target50327]
    exact ⟨move50327, price17141⟩
  · unfold CheckedAddress
    rw [target50328]
    exact ⟨move50328, price17141⟩
  · unfold CheckedAddress
    rw [target50329]
    exact ⟨move50329, price17139⟩
  · unfold CheckedAddress
    rw [target50330]
    exact ⟨move50330, price17137⟩

end Levine.RankThreeLowCharts.Chart249
