import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50251 : moveTest 50251 = true := by kernel_check_true
private theorem target50251 : target (flat 50251) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50252 : moveTest 50252 = true := by kernel_check_true
private theorem target50252 : target (flat 50252) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50253 : moveTest 50253 = true := by kernel_check_true
private theorem target50253 : target (flat 50253) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50254 : moveTest 50254 = true := by kernel_check_true
private theorem target50254 : target (flat 50254) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50255 : moveTest 50255 = true := by kernel_check_true
private theorem target50255 : target (flat 50255) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50256 : moveTest 50256 = true := by kernel_check_true
private theorem target50256 : target (flat 50256) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50257 : moveTest 50257 = true := by kernel_check_true
private theorem target50257 : target (flat 50257) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50258 : moveTest 50258 = true := by kernel_check_true
private theorem target50258 : target (flat 50258) = 17142 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 50251 ≤ a) (hi : a < 50259) :
    CheckedAddress a := by
  have choice : a = 50251 ∨ a = 50252 ∨ a = 50253 ∨ a = 50254 ∨ a = 50255 ∨ a = 50256 ∨ a = 50257 ∨ a = 50258 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50251]
    exact ⟨move50251, price17137⟩
  · unfold CheckedAddress
    rw [target50252]
    exact ⟨move50252, price17136⟩
  · unfold CheckedAddress
    rw [target50253]
    exact ⟨move50253, price17136⟩
  · unfold CheckedAddress
    rw [target50254]
    exact ⟨move50254, price17138⟩
  · unfold CheckedAddress
    rw [target50255]
    exact ⟨move50255, price17143⟩
  · unfold CheckedAddress
    rw [target50256]
    exact ⟨move50256, price17143⟩
  · unfold CheckedAddress
    rw [target50257]
    exact ⟨move50257, price17142⟩
  · unfold CheckedAddress
    rw [target50258]
    exact ⟨move50258, price17142⟩

end Levine.RankThreeLowCharts.Chart249
