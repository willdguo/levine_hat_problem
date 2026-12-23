import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68958 : moveTest 68958 = true := by kernel_check_true
private theorem target68958 : target (flat 68958) = 24333 := of_decide_eq_true (by kernel_check_true)

private theorem move68959 : moveTest 68959 = true := by kernel_check_true
private theorem target68959 : target (flat 68959) = 24321 := of_decide_eq_true (by kernel_check_true)

private theorem move68960 : moveTest 68960 = true := by kernel_check_true
private theorem target68960 : target (flat 68960) = 24338 := of_decide_eq_true (by kernel_check_true)

private theorem move68961 : moveTest 68961 = true := by kernel_check_true
private theorem target68961 : target (flat 68961) = 24338 := of_decide_eq_true (by kernel_check_true)

private theorem move68962 : moveTest 68962 = true := by kernel_check_true
private theorem target68962 : target (flat 68962) = 24322 := of_decide_eq_true (by kernel_check_true)

private theorem move68963 : moveTest 68963 = true := by kernel_check_true
private theorem target68963 : target (flat 68963) = 24340 := of_decide_eq_true (by kernel_check_true)

private theorem move68964 : moveTest 68964 = true := by kernel_check_true
private theorem target68964 : target (flat 68964) = 24323 := of_decide_eq_true (by kernel_check_true)

private theorem move68965 : moveTest 68965 = true := by kernel_check_true
private theorem target68965 : target (flat 68965) = 24341 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 68958 ≤ a) (hi : a < 68966) :
    CheckedAddress a := by
  have choice : a = 68958 ∨ a = 68959 ∨ a = 68960 ∨ a = 68961 ∨ a = 68962 ∨ a = 68963 ∨ a = 68964 ∨ a = 68965 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68958]
    exact ⟨move68958, price24333⟩
  · unfold CheckedAddress
    rw [target68959]
    exact ⟨move68959, price24321⟩
  · unfold CheckedAddress
    rw [target68960]
    exact ⟨move68960, price24338⟩
  · unfold CheckedAddress
    rw [target68961]
    exact ⟨move68961, price24338⟩
  · unfold CheckedAddress
    rw [target68962]
    exact ⟨move68962, price24322⟩
  · unfold CheckedAddress
    rw [target68963]
    exact ⟨move68963, price24340⟩
  · unfold CheckedAddress
    rw [target68964]
    exact ⟨move68964, price24323⟩
  · unfold CheckedAddress
    rw [target68965]
    exact ⟨move68965, price24341⟩

end Levine.RankThreeLowCharts.Chart433
