import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50267 : moveTest 50267 = true := by kernel_check_true
private theorem target50267 : target (flat 50267) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50268 : moveTest 50268 = true := by kernel_check_true
private theorem target50268 : target (flat 50268) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50269 : moveTest 50269 = true := by kernel_check_true
private theorem target50269 : target (flat 50269) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50270 : moveTest 50270 = true := by kernel_check_true
private theorem target50270 : target (flat 50270) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50271 : moveTest 50271 = true := by kernel_check_true
private theorem target50271 : target (flat 50271) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50272 : moveTest 50272 = true := by kernel_check_true
private theorem target50272 : target (flat 50272) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50273 : moveTest 50273 = true := by kernel_check_true
private theorem target50273 : target (flat 50273) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50274 : moveTest 50274 = true := by kernel_check_true
private theorem target50274 : target (flat 50274) = 17132 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 50267 ≤ a) (hi : a < 50275) :
    CheckedAddress a := by
  have choice : a = 50267 ∨ a = 50268 ∨ a = 50269 ∨ a = 50270 ∨ a = 50271 ∨ a = 50272 ∨ a = 50273 ∨ a = 50274 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50267]
    exact ⟨move50267, price17136⟩
  · unfold CheckedAddress
    rw [target50268]
    exact ⟨move50268, price17141⟩
  · unfold CheckedAddress
    rw [target50269]
    exact ⟨move50269, price17141⟩
  · unfold CheckedAddress
    rw [target50270]
    exact ⟨move50270, price17143⟩
  · unfold CheckedAddress
    rw [target50271]
    exact ⟨move50271, price17136⟩
  · unfold CheckedAddress
    rw [target50272]
    exact ⟨move50272, price17141⟩
  · unfold CheckedAddress
    rw [target50273]
    exact ⟨move50273, price17141⟩
  · unfold CheckedAddress
    rw [target50274]
    exact ⟨move50274, price17132⟩

end Levine.RankThreeLowCharts.Chart249
