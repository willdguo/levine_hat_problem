import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115529 : moveTest 115529 = true := by kernel_check_true
private theorem target115529 : target (flat 115529) = 50410 := of_decide_eq_true (by kernel_check_true)

private theorem move115530 : moveTest 115530 = true := by kernel_check_true
private theorem target115530 : target (flat 115530) = 50410 := of_decide_eq_true (by kernel_check_true)

private theorem move115531 : moveTest 115531 = true := by kernel_check_true
private theorem target115531 : target (flat 115531) = 50415 := of_decide_eq_true (by kernel_check_true)

private theorem move115532 : moveTest 115532 = true := by kernel_check_true
private theorem target115532 : target (flat 115532) = 50415 := of_decide_eq_true (by kernel_check_true)

private theorem move115533 : moveTest 115533 = true := by kernel_check_true
private theorem target115533 : target (flat 115533) = 50417 := of_decide_eq_true (by kernel_check_true)

private theorem move115534 : moveTest 115534 = true := by kernel_check_true
private theorem target115534 : target (flat 115534) = 50434 := of_decide_eq_true (by kernel_check_true)

private theorem move115535 : moveTest 115535 = true := by kernel_check_true
private theorem target115535 : target (flat 115535) = 50434 := of_decide_eq_true (by kernel_check_true)

private theorem move115536 : moveTest 115536 = true := by kernel_check_true
private theorem target115536 : target (flat 115536) = 50433 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 115529 ≤ a) (hi : a < 115537) :
    CheckedAddress a := by
  have choice : a = 115529 ∨ a = 115530 ∨ a = 115531 ∨ a = 115532 ∨ a = 115533 ∨ a = 115534 ∨ a = 115535 ∨ a = 115536 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115529]
    exact ⟨move115529, price50410⟩
  · unfold CheckedAddress
    rw [target115530]
    exact ⟨move115530, price50410⟩
  · unfold CheckedAddress
    rw [target115531]
    exact ⟨move115531, price50415⟩
  · unfold CheckedAddress
    rw [target115532]
    exact ⟨move115532, price50415⟩
  · unfold CheckedAddress
    rw [target115533]
    exact ⟨move115533, price50417⟩
  · unfold CheckedAddress
    rw [target115534]
    exact ⟨move115534, price50434⟩
  · unfold CheckedAddress
    rw [target115535]
    exact ⟨move115535, price50434⟩
  · unfold CheckedAddress
    rw [target115536]
    exact ⟨move115536, price50433⟩

end Levine.RankThreeLowCharts.Chart1500
