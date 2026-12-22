import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50283 : moveTest 50283 = true := by kernel_check_true
private theorem target50283 : target (flat 50283) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50284 : moveTest 50284 = true := by kernel_check_true
private theorem target50284 : target (flat 50284) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50285 : moveTest 50285 = true := by kernel_check_true
private theorem target50285 : target (flat 50285) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50286 : moveTest 50286 = true := by kernel_check_true
private theorem target50286 : target (flat 50286) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50287 : moveTest 50287 = true := by kernel_check_true
private theorem target50287 : target (flat 50287) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50288 : moveTest 50288 = true := by kernel_check_true
private theorem target50288 : target (flat 50288) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50289 : moveTest 50289 = true := by kernel_check_true
private theorem target50289 : target (flat 50289) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50290 : moveTest 50290 = true := by kernel_check_true
private theorem target50290 : target (flat 50290) = 17142 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 50283 ≤ a) (hi : a < 50291) :
    CheckedAddress a := by
  have choice : a = 50283 ∨ a = 50284 ∨ a = 50285 ∨ a = 50286 ∨ a = 50287 ∨ a = 50288 ∨ a = 50289 ∨ a = 50290 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50283]
    exact ⟨move50283, price17139⟩
  · unfold CheckedAddress
    rw [target50284]
    exact ⟨move50284, price17139⟩
  · unfold CheckedAddress
    rw [target50285]
    exact ⟨move50285, price17142⟩
  · unfold CheckedAddress
    rw [target50286]
    exact ⟨move50286, price17143⟩
  · unfold CheckedAddress
    rw [target50287]
    exact ⟨move50287, price17137⟩
  · unfold CheckedAddress
    rw [target50288]
    exact ⟨move50288, price17139⟩
  · unfold CheckedAddress
    rw [target50289]
    exact ⟨move50289, price17139⟩
  · unfold CheckedAddress
    rw [target50290]
    exact ⟨move50290, price17142⟩

end Levine.RankThreeLowCharts.Chart249
