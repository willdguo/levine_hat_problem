import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18907 : moveTest 18907 = true := by kernel_check_true
private theorem target18907 : target (flat 18907) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18908 : moveTest 18908 = true := by kernel_check_true
private theorem target18908 : target (flat 18908) = 3252 := of_decide_eq_true (by kernel_check_true)

private theorem move18909 : moveTest 18909 = true := by kernel_check_true
private theorem target18909 : target (flat 18909) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18910 : moveTest 18910 = true := by kernel_check_true
private theorem target18910 : target (flat 18910) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18911 : moveTest 18911 = true := by kernel_check_true
private theorem target18911 : target (flat 18911) = 3264 := of_decide_eq_true (by kernel_check_true)

private theorem move18912 : moveTest 18912 = true := by kernel_check_true
private theorem target18912 : target (flat 18912) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18913 : moveTest 18913 = true := by kernel_check_true
private theorem target18913 : target (flat 18913) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18914 : moveTest 18914 = true := by kernel_check_true
private theorem target18914 : target (flat 18914) = 3273 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 18907 ≤ a) (hi : a < 18915) :
    CheckedAddress a := by
  have choice : a = 18907 ∨ a = 18908 ∨ a = 18909 ∨ a = 18910 ∨ a = 18911 ∨ a = 18912 ∨ a = 18913 ∨ a = 18914 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18907]
    exact ⟨move18907, price3255⟩
  · unfold CheckedAddress
    rw [target18908]
    exact ⟨move18908, price3252⟩
  · unfold CheckedAddress
    rw [target18909]
    exact ⟨move18909, price3257⟩
  · unfold CheckedAddress
    rw [target18910]
    exact ⟨move18910, price3257⟩
  · unfold CheckedAddress
    rw [target18911]
    exact ⟨move18911, price3264⟩
  · unfold CheckedAddress
    rw [target18912]
    exact ⟨move18912, price3267⟩
  · unfold CheckedAddress
    rw [target18913]
    exact ⟨move18913, price3261⟩
  · unfold CheckedAddress
    rw [target18914]
    exact ⟨move18914, price3273⟩

end Levine.RankThreeLowCharts.Chart41
