import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109005 : moveTest 109005 = true := by kernel_check_true
private theorem target109005 : target (flat 109005) = 45821 := of_decide_eq_true (by kernel_check_true)

private theorem move109006 : moveTest 109006 = true := by kernel_check_true
private theorem target109006 : target (flat 109006) = 45822 := of_decide_eq_true (by kernel_check_true)

private theorem move109007 : moveTest 109007 = true := by kernel_check_true
private theorem target109007 : target (flat 109007) = 45799 := of_decide_eq_true (by kernel_check_true)

private theorem move109008 : moveTest 109008 = true := by kernel_check_true
private theorem target109008 : target (flat 109008) = 45800 := of_decide_eq_true (by kernel_check_true)

private theorem move109009 : moveTest 109009 = true := by kernel_check_true
private theorem target109009 : target (flat 109009) = 45832 := of_decide_eq_true (by kernel_check_true)

private theorem move109010 : moveTest 109010 = true := by kernel_check_true
private theorem target109010 : target (flat 109010) = 45835 := of_decide_eq_true (by kernel_check_true)

private theorem move109011 : moveTest 109011 = true := by kernel_check_true
private theorem target109011 : target (flat 109011) = 45823 := of_decide_eq_true (by kernel_check_true)

private theorem move109012 : moveTest 109012 = true := by kernel_check_true
private theorem target109012 : target (flat 109012) = 45824 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 109005 ≤ a) (hi : a < 109013) :
    CheckedAddress a := by
  have choice : a = 109005 ∨ a = 109006 ∨ a = 109007 ∨ a = 109008 ∨ a = 109009 ∨ a = 109010 ∨ a = 109011 ∨ a = 109012 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109005]
    exact ⟨move109005, price45821⟩
  · unfold CheckedAddress
    rw [target109006]
    exact ⟨move109006, price45822⟩
  · unfold CheckedAddress
    rw [target109007]
    exact ⟨move109007, price45799⟩
  · unfold CheckedAddress
    rw [target109008]
    exact ⟨move109008, price45800⟩
  · unfold CheckedAddress
    rw [target109009]
    exact ⟨move109009, price45832⟩
  · unfold CheckedAddress
    rw [target109010]
    exact ⟨move109010, price45835⟩
  · unfold CheckedAddress
    rw [target109011]
    exact ⟨move109011, price45823⟩
  · unfold CheckedAddress
    rw [target109012]
    exact ⟨move109012, price45824⟩

end Levine.RankThreeLowCharts.Chart1092
