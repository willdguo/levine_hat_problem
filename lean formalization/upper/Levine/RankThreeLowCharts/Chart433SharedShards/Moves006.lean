import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68990 : moveTest 68990 = true := by kernel_check_true
private theorem target68990 : target (flat 68990) = 24326 := of_decide_eq_true (by kernel_check_true)

private theorem move68991 : moveTest 68991 = true := by kernel_check_true
private theorem target68991 : target (flat 68991) = 24346 := of_decide_eq_true (by kernel_check_true)

private theorem move68992 : moveTest 68992 = true := by kernel_check_true
private theorem target68992 : target (flat 68992) = 24343 := of_decide_eq_true (by kernel_check_true)

private theorem move68993 : moveTest 68993 = true := by kernel_check_true
private theorem target68993 : target (flat 68993) = 24325 := of_decide_eq_true (by kernel_check_true)

private theorem move68994 : moveTest 68994 = true := by kernel_check_true
private theorem target68994 : target (flat 68994) = 24342 := of_decide_eq_true (by kernel_check_true)

private theorem move68995 : moveTest 68995 = true := by kernel_check_true
private theorem target68995 : target (flat 68995) = 24344 := of_decide_eq_true (by kernel_check_true)

private theorem move68996 : moveTest 68996 = true := by kernel_check_true
private theorem target68996 : target (flat 68996) = 24326 := of_decide_eq_true (by kernel_check_true)

private theorem move68997 : moveTest 68997 = true := by kernel_check_true
private theorem target68997 : target (flat 68997) = 24343 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 68990 ≤ a) (hi : a < 68998) :
    CheckedAddress a := by
  have choice : a = 68990 ∨ a = 68991 ∨ a = 68992 ∨ a = 68993 ∨ a = 68994 ∨ a = 68995 ∨ a = 68996 ∨ a = 68997 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68990]
    exact ⟨move68990, price24326⟩
  · unfold CheckedAddress
    rw [target68991]
    exact ⟨move68991, price24346⟩
  · unfold CheckedAddress
    rw [target68992]
    exact ⟨move68992, price24343⟩
  · unfold CheckedAddress
    rw [target68993]
    exact ⟨move68993, price24325⟩
  · unfold CheckedAddress
    rw [target68994]
    exact ⟨move68994, price24342⟩
  · unfold CheckedAddress
    rw [target68995]
    exact ⟨move68995, price24344⟩
  · unfold CheckedAddress
    rw [target68996]
    exact ⟨move68996, price24326⟩
  · unfold CheckedAddress
    rw [target68997]
    exact ⟨move68997, price24343⟩

end Levine.RankThreeLowCharts.Chart433
