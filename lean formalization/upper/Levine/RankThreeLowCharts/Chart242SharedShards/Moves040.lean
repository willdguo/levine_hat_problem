import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50005 : moveTest 50005 = true := by kernel_check_true
private theorem target50005 : target (flat 50005) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move50006 : moveTest 50006 = true := by kernel_check_true
private theorem target50006 : target (flat 50006) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move50007 : moveTest 50007 = true := by kernel_check_true
private theorem target50007 : target (flat 50007) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move50008 : moveTest 50008 = true := by kernel_check_true
private theorem target50008 : target (flat 50008) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move50009 : moveTest 50009 = true := by kernel_check_true
private theorem target50009 : target (flat 50009) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move50010 : moveTest 50010 = true := by kernel_check_true
private theorem target50010 : target (flat 50010) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move50011 : moveTest 50011 = true := by kernel_check_true
private theorem target50011 : target (flat 50011) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move50012 : moveTest 50012 = true := by kernel_check_true
private theorem target50012 : target (flat 50012) = 17101 := of_decide_eq_true (by kernel_check_true)

theorem moves40 (a : ℕ) (lo : 50005 ≤ a) (hi : a < 50013) :
    CheckedAddress a := by
  have choice : a = 50005 ∨ a = 50006 ∨ a = 50007 ∨ a = 50008 ∨ a = 50009 ∨ a = 50010 ∨ a = 50011 ∨ a = 50012 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50005]
    exact ⟨move50005, price17101⟩
  · unfold CheckedAddress
    rw [target50006]
    exact ⟨move50006, price17100⟩
  · unfold CheckedAddress
    rw [target50007]
    exact ⟨move50007, price17092⟩
  · unfold CheckedAddress
    rw [target50008]
    exact ⟨move50008, price17103⟩
  · unfold CheckedAddress
    rw [target50009]
    exact ⟨move50009, price17099⟩
  · unfold CheckedAddress
    rw [target50010]
    exact ⟨move50010, price17101⟩
  · unfold CheckedAddress
    rw [target50011]
    exact ⟨move50011, price17096⟩
  · unfold CheckedAddress
    rw [target50012]
    exact ⟨move50012, price17101⟩

end Levine.RankThreeLowCharts.Chart242
