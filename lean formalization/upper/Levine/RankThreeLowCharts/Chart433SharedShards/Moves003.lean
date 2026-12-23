import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68966 : moveTest 68966 = true := by kernel_check_true
private theorem target68966 : target (flat 68966) = 24341 := of_decide_eq_true (by kernel_check_true)

private theorem move68967 : moveTest 68967 = true := by kernel_check_true
private theorem target68967 : target (flat 68967) = 24314 := of_decide_eq_true (by kernel_check_true)

private theorem move68968 : moveTest 68968 = true := by kernel_check_true
private theorem target68968 : target (flat 68968) = 24311 := of_decide_eq_true (by kernel_check_true)

private theorem move68969 : moveTest 68969 = true := by kernel_check_true
private theorem target68969 : target (flat 68969) = 24327 := of_decide_eq_true (by kernel_check_true)

private theorem move68970 : moveTest 68970 = true := by kernel_check_true
private theorem target68970 : target (flat 68970) = 24303 := of_decide_eq_true (by kernel_check_true)

private theorem move68971 : moveTest 68971 = true := by kernel_check_true
private theorem target68971 : target (flat 68971) = 24309 := of_decide_eq_true (by kernel_check_true)

private theorem move68972 : moveTest 68972 = true := by kernel_check_true
private theorem target68972 : target (flat 68972) = 24308 := of_decide_eq_true (by kernel_check_true)

private theorem move68973 : moveTest 68973 = true := by kernel_check_true
private theorem target68973 : target (flat 68973) = 24317 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 68966 ≤ a) (hi : a < 68974) :
    CheckedAddress a := by
  have choice : a = 68966 ∨ a = 68967 ∨ a = 68968 ∨ a = 68969 ∨ a = 68970 ∨ a = 68971 ∨ a = 68972 ∨ a = 68973 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68966]
    exact ⟨move68966, price24341⟩
  · unfold CheckedAddress
    rw [target68967]
    exact ⟨move68967, price24314⟩
  · unfold CheckedAddress
    rw [target68968]
    exact ⟨move68968, price24311⟩
  · unfold CheckedAddress
    rw [target68969]
    exact ⟨move68969, price24327⟩
  · unfold CheckedAddress
    rw [target68970]
    exact ⟨move68970, price24303⟩
  · unfold CheckedAddress
    rw [target68971]
    exact ⟨move68971, price24309⟩
  · unfold CheckedAddress
    rw [target68972]
    exact ⟨move68972, price24308⟩
  · unfold CheckedAddress
    rw [target68973]
    exact ⟨move68973, price24317⟩

end Levine.RankThreeLowCharts.Chart433
