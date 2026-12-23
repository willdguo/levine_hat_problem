import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68363 : moveTest 68363 = true := by kernel_check_true
private theorem target68363 : target (flat 68363) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68364 : moveTest 68364 = true := by kernel_check_true
private theorem target68364 : target (flat 68364) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68365 : moveTest 68365 = true := by kernel_check_true
private theorem target68365 : target (flat 68365) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68366 : moveTest 68366 = true := by kernel_check_true
private theorem target68366 : target (flat 68366) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68367 : moveTest 68367 = true := by kernel_check_true
private theorem target68367 : target (flat 68367) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68368 : moveTest 68368 = true := by kernel_check_true
private theorem target68368 : target (flat 68368) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68369 : moveTest 68369 = true := by kernel_check_true
private theorem target68369 : target (flat 68369) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68370 : moveTest 68370 = true := by kernel_check_true
private theorem target68370 : target (flat 68370) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves46 (a : ℕ) (lo : 68363 ≤ a) (hi : a < 68371) :
    CheckedAddress a := by
  have choice : a = 68363 ∨ a = 68364 ∨ a = 68365 ∨ a = 68366 ∨ a = 68367 ∨ a = 68368 ∨ a = 68369 ∨ a = 68370 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68363]
    exact ⟨move68363, price24092⟩
  · unfold CheckedAddress
    rw [target68364]
    exact ⟨move68364, price24089⟩
  · unfold CheckedAddress
    rw [target68365]
    exact ⟨move68365, price24089⟩
  · unfold CheckedAddress
    rw [target68366]
    exact ⟨move68366, price24091⟩
  · unfold CheckedAddress
    rw [target68367]
    exact ⟨move68367, price24091⟩
  · unfold CheckedAddress
    rw [target68368]
    exact ⟨move68368, price24085⟩
  · unfold CheckedAddress
    rw [target68369]
    exact ⟨move68369, price24083⟩
  · unfold CheckedAddress
    rw [target68370]
    exact ⟨move68370, price24088⟩

end Levine.RankThreeLowCharts.Chart428
