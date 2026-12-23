import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115269 : moveTest 115269 = true := by kernel_check_true
private theorem target115269 : target (flat 115269) = 50287 := of_decide_eq_true (by kernel_check_true)

private theorem move115270 : moveTest 115270 = true := by kernel_check_true
private theorem target115270 : target (flat 115270) = 50286 := of_decide_eq_true (by kernel_check_true)

private theorem move115271 : moveTest 115271 = true := by kernel_check_true
private theorem target115271 : target (flat 115271) = 50287 := of_decide_eq_true (by kernel_check_true)

private theorem move115272 : moveTest 115272 = true := by kernel_check_true
private theorem target115272 : target (flat 115272) = 50286 := of_decide_eq_true (by kernel_check_true)

private theorem move115273 : moveTest 115273 = true := by kernel_check_true
private theorem target115273 : target (flat 115273) = 50269 := of_decide_eq_true (by kernel_check_true)

private theorem move115274 : moveTest 115274 = true := by kernel_check_true
private theorem target115274 : target (flat 115274) = 50266 := of_decide_eq_true (by kernel_check_true)

private theorem move115275 : moveTest 115275 = true := by kernel_check_true
private theorem target115275 : target (flat 115275) = 50265 := of_decide_eq_true (by kernel_check_true)

private theorem move115276 : moveTest 115276 = true := by kernel_check_true
private theorem target115276 : target (flat 115276) = 50269 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 115269 ≤ a) (hi : a < 115277) :
    CheckedAddress a := by
  have choice : a = 115269 ∨ a = 115270 ∨ a = 115271 ∨ a = 115272 ∨ a = 115273 ∨ a = 115274 ∨ a = 115275 ∨ a = 115276 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115269]
    exact ⟨move115269, price50287⟩
  · unfold CheckedAddress
    rw [target115270]
    exact ⟨move115270, price50286⟩
  · unfold CheckedAddress
    rw [target115271]
    exact ⟨move115271, price50287⟩
  · unfold CheckedAddress
    rw [target115272]
    exact ⟨move115272, price50286⟩
  · unfold CheckedAddress
    rw [target115273]
    exact ⟨move115273, price50269⟩
  · unfold CheckedAddress
    rw [target115274]
    exact ⟨move115274, price50266⟩
  · unfold CheckedAddress
    rw [target115275]
    exact ⟨move115275, price50265⟩
  · unfold CheckedAddress
    rw [target115276]
    exact ⟨move115276, price50269⟩

end Levine.RankThreeLowCharts.Chart1479
