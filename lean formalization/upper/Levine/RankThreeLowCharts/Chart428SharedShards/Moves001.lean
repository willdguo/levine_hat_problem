import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68003 : moveTest 68003 = true := by kernel_check_true
private theorem target68003 : target (flat 68003) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68004 : moveTest 68004 = true := by kernel_check_true
private theorem target68004 : target (flat 68004) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68005 : moveTest 68005 = true := by kernel_check_true
private theorem target68005 : target (flat 68005) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68006 : moveTest 68006 = true := by kernel_check_true
private theorem target68006 : target (flat 68006) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68007 : moveTest 68007 = true := by kernel_check_true
private theorem target68007 : target (flat 68007) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68008 : moveTest 68008 = true := by kernel_check_true
private theorem target68008 : target (flat 68008) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68009 : moveTest 68009 = true := by kernel_check_true
private theorem target68009 : target (flat 68009) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68010 : moveTest 68010 = true := by kernel_check_true
private theorem target68010 : target (flat 68010) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 68003 ≤ a) (hi : a < 68011) :
    CheckedAddress a := by
  have choice : a = 68003 ∨ a = 68004 ∨ a = 68005 ∨ a = 68006 ∨ a = 68007 ∨ a = 68008 ∨ a = 68009 ∨ a = 68010 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68003]
    exact ⟨move68003, price24090⟩
  · unfold CheckedAddress
    rw [target68004]
    exact ⟨move68004, price24090⟩
  · unfold CheckedAddress
    rw [target68005]
    exact ⟨move68005, price24088⟩
  · unfold CheckedAddress
    rw [target68006]
    exact ⟨move68006, price24089⟩
  · unfold CheckedAddress
    rw [target68007]
    exact ⟨move68007, price24094⟩
  · unfold CheckedAddress
    rw [target68008]
    exact ⟨move68008, price24089⟩
  · unfold CheckedAddress
    rw [target68009]
    exact ⟨move68009, price24088⟩
  · unfold CheckedAddress
    rw [target68010]
    exact ⟨move68010, price24088⟩

end Levine.RankThreeLowCharts.Chart428
