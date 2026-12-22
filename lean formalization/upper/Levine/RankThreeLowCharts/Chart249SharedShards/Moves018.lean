import Levine.RankThreeLowCharts.Chart249SharedShards.Input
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

private theorem move50387 : moveTest 50387 = true := by kernel_check_true
private theorem target50387 : target (flat 50387) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50388 : moveTest 50388 = true := by kernel_check_true
private theorem target50388 : target (flat 50388) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50389 : moveTest 50389 = true := by kernel_check_true
private theorem target50389 : target (flat 50389) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50390 : moveTest 50390 = true := by kernel_check_true
private theorem target50390 : target (flat 50390) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50391 : moveTest 50391 = true := by kernel_check_true
private theorem target50391 : target (flat 50391) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50392 : moveTest 50392 = true := by kernel_check_true
private theorem target50392 : target (flat 50392) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50393 : moveTest 50393 = true := by kernel_check_true
private theorem target50393 : target (flat 50393) = 17140 := of_decide_eq_true (by kernel_check_true)

private theorem move50394 : moveTest 50394 = true := by kernel_check_true
private theorem target50394 : target (flat 50394) = 17140 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 50387 ≤ a) (hi : a < 50395) :
    CheckedAddress a := by
  have choice : a = 50387 ∨ a = 50388 ∨ a = 50389 ∨ a = 50390 ∨ a = 50391 ∨ a = 50392 ∨ a = 50393 ∨ a = 50394 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50387]
    exact ⟨move50387, price17137⟩
  · unfold CheckedAddress
    rw [target50388]
    exact ⟨move50388, price17135⟩
  · unfold CheckedAddress
    rw [target50389]
    exact ⟨move50389, price17142⟩
  · unfold CheckedAddress
    rw [target50390]
    exact ⟨move50390, price17139⟩
  · unfold CheckedAddress
    rw [target50391]
    exact ⟨move50391, price17139⟩
  · unfold CheckedAddress
    rw [target50392]
    exact ⟨move50392, price17142⟩
  · unfold CheckedAddress
    rw [target50393]
    exact ⟨move50393, price17140⟩
  · unfold CheckedAddress
    rw [target50394]
    exact ⟨move50394, price17140⟩

end Levine.RankThreeLowCharts.Chart249
