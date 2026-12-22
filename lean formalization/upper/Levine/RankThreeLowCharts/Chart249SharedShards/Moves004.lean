import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50275 : moveTest 50275 = true := by kernel_check_true
private theorem target50275 : target (flat 50275) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50276 : moveTest 50276 = true := by kernel_check_true
private theorem target50276 : target (flat 50276) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50277 : moveTest 50277 = true := by kernel_check_true
private theorem target50277 : target (flat 50277) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50278 : moveTest 50278 = true := by kernel_check_true
private theorem target50278 : target (flat 50278) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50279 : moveTest 50279 = true := by kernel_check_true
private theorem target50279 : target (flat 50279) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50280 : moveTest 50280 = true := by kernel_check_true
private theorem target50280 : target (flat 50280) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50281 : moveTest 50281 = true := by kernel_check_true
private theorem target50281 : target (flat 50281) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50282 : moveTest 50282 = true := by kernel_check_true
private theorem target50282 : target (flat 50282) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 50275 ≤ a) (hi : a < 50283) :
    CheckedAddress a := by
  have choice : a = 50275 ∨ a = 50276 ∨ a = 50277 ∨ a = 50278 ∨ a = 50279 ∨ a = 50280 ∨ a = 50281 ∨ a = 50282 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50275]
    exact ⟨move50275, price17136⟩
  · unfold CheckedAddress
    rw [target50276]
    exact ⟨move50276, price17136⟩
  · unfold CheckedAddress
    rw [target50277]
    exact ⟨move50277, price17134⟩
  · unfold CheckedAddress
    rw [target50278]
    exact ⟨move50278, price17134⟩
  · unfold CheckedAddress
    rw [target50279]
    exact ⟨move50279, price17138⟩
  · unfold CheckedAddress
    rw [target50280]
    exact ⟨move50280, price17143⟩
  · unfold CheckedAddress
    rw [target50281]
    exact ⟨move50281, price17143⟩
  · unfold CheckedAddress
    rw [target50282]
    exact ⟨move50282, price17137⟩

end Levine.RankThreeLowCharts.Chart249
