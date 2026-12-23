import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109077 : moveTest 109077 = true := by kernel_check_true
private theorem target109077 : target (flat 109077) = 45818 := of_decide_eq_true (by kernel_check_true)

private theorem move109078 : moveTest 109078 = true := by kernel_check_true
private theorem target109078 : target (flat 109078) = 45796 := of_decide_eq_true (by kernel_check_true)

private theorem move109079 : moveTest 109079 = true := by kernel_check_true
private theorem target109079 : target (flat 109079) = 45795 := of_decide_eq_true (by kernel_check_true)

private theorem move109080 : moveTest 109080 = true := by kernel_check_true
private theorem target109080 : target (flat 109080) = 45800 := of_decide_eq_true (by kernel_check_true)

private theorem move109081 : moveTest 109081 = true := by kernel_check_true
private theorem target109081 : target (flat 109081) = 45799 := of_decide_eq_true (by kernel_check_true)

private theorem move109082 : moveTest 109082 = true := by kernel_check_true
private theorem target109082 : target (flat 109082) = 45816 := of_decide_eq_true (by kernel_check_true)

private theorem move109083 : moveTest 109083 = true := by kernel_check_true
private theorem target109083 : target (flat 109083) = 45817 := of_decide_eq_true (by kernel_check_true)

private theorem move109084 : moveTest 109084 = true := by kernel_check_true
private theorem target109084 : target (flat 109084) = 45815 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 109077 ≤ a) (hi : a < 109085) :
    CheckedAddress a := by
  have choice : a = 109077 ∨ a = 109078 ∨ a = 109079 ∨ a = 109080 ∨ a = 109081 ∨ a = 109082 ∨ a = 109083 ∨ a = 109084 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109077]
    exact ⟨move109077, price45818⟩
  · unfold CheckedAddress
    rw [target109078]
    exact ⟨move109078, price45796⟩
  · unfold CheckedAddress
    rw [target109079]
    exact ⟨move109079, price45795⟩
  · unfold CheckedAddress
    rw [target109080]
    exact ⟨move109080, price45800⟩
  · unfold CheckedAddress
    rw [target109081]
    exact ⟨move109081, price45799⟩
  · unfold CheckedAddress
    rw [target109082]
    exact ⟨move109082, price45816⟩
  · unfold CheckedAddress
    rw [target109083]
    exact ⟨move109083, price45817⟩
  · unfold CheckedAddress
    rw [target109084]
    exact ⟨move109084, price45815⟩

end Levine.RankThreeLowCharts.Chart1092
