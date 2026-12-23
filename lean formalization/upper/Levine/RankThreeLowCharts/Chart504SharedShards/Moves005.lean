import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79720 : moveTest 79720 = true := by kernel_check_true
private theorem target79720 : target (flat 79720) = 30626 := of_decide_eq_true (by kernel_check_true)

private theorem move79721 : moveTest 79721 = true := by kernel_check_true
private theorem target79721 : target (flat 79721) = 30603 := of_decide_eq_true (by kernel_check_true)

private theorem move79722 : moveTest 79722 = true := by kernel_check_true
private theorem target79722 : target (flat 79722) = 30639 := of_decide_eq_true (by kernel_check_true)

private theorem move79723 : moveTest 79723 = true := by kernel_check_true
private theorem target79723 : target (flat 79723) = 30630 := of_decide_eq_true (by kernel_check_true)

private theorem move79724 : moveTest 79724 = true := by kernel_check_true
private theorem target79724 : target (flat 79724) = 30600 := of_decide_eq_true (by kernel_check_true)

private theorem move79725 : moveTest 79725 = true := by kernel_check_true
private theorem target79725 : target (flat 79725) = 30636 := of_decide_eq_true (by kernel_check_true)

private theorem move79726 : moveTest 79726 = true := by kernel_check_true
private theorem target79726 : target (flat 79726) = 30631 := of_decide_eq_true (by kernel_check_true)

private theorem move79727 : moveTest 79727 = true := by kernel_check_true
private theorem target79727 : target (flat 79727) = 30600 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 79720 ≤ a) (hi : a < 79728) :
    CheckedAddress a := by
  have choice : a = 79720 ∨ a = 79721 ∨ a = 79722 ∨ a = 79723 ∨ a = 79724 ∨ a = 79725 ∨ a = 79726 ∨ a = 79727 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79720]
    exact ⟨move79720, price30626⟩
  · unfold CheckedAddress
    rw [target79721]
    exact ⟨move79721, price30603⟩
  · unfold CheckedAddress
    rw [target79722]
    exact ⟨move79722, price30639⟩
  · unfold CheckedAddress
    rw [target79723]
    exact ⟨move79723, price30630⟩
  · unfold CheckedAddress
    rw [target79724]
    exact ⟨move79724, price30600⟩
  · unfold CheckedAddress
    rw [target79725]
    exact ⟨move79725, price30636⟩
  · unfold CheckedAddress
    rw [target79726]
    exact ⟨move79726, price30631⟩
  · unfold CheckedAddress
    rw [target79727]
    exact ⟨move79727, price30600⟩

end Levine.RankThreeLowCharts.Chart504
