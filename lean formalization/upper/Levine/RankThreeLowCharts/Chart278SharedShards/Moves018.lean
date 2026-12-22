import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56911 : moveTest 56911 = true := by kernel_check_true
private theorem target56911 : target (flat 56911) = 18827 := of_decide_eq_true (by kernel_check_true)

private theorem move56912 : moveTest 56912 = true := by kernel_check_true
private theorem target56912 : target (flat 56912) = 18845 := of_decide_eq_true (by kernel_check_true)

private theorem move56913 : moveTest 56913 = true := by kernel_check_true
private theorem target56913 : target (flat 56913) = 18842 := of_decide_eq_true (by kernel_check_true)

private theorem move56914 : moveTest 56914 = true := by kernel_check_true
private theorem target56914 : target (flat 56914) = 18825 := of_decide_eq_true (by kernel_check_true)

private theorem move56915 : moveTest 56915 = true := by kernel_check_true
private theorem target56915 : target (flat 56915) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56916 : moveTest 56916 = true := by kernel_check_true
private theorem target56916 : target (flat 56916) = 18846 := of_decide_eq_true (by kernel_check_true)

private theorem move56917 : moveTest 56917 = true := by kernel_check_true
private theorem target56917 : target (flat 56917) = 18837 := of_decide_eq_true (by kernel_check_true)

private theorem move56918 : moveTest 56918 = true := by kernel_check_true
private theorem target56918 : target (flat 56918) = 18836 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 56911 ≤ a) (hi : a < 56919) :
    CheckedAddress a := by
  have choice : a = 56911 ∨ a = 56912 ∨ a = 56913 ∨ a = 56914 ∨ a = 56915 ∨ a = 56916 ∨ a = 56917 ∨ a = 56918 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56911]
    exact ⟨move56911, price18827⟩
  · unfold CheckedAddress
    rw [target56912]
    exact ⟨move56912, price18845⟩
  · unfold CheckedAddress
    rw [target56913]
    exact ⟨move56913, price18842⟩
  · unfold CheckedAddress
    rw [target56914]
    exact ⟨move56914, price18825⟩
  · unfold CheckedAddress
    rw [target56915]
    exact ⟨move56915, price18835⟩
  · unfold CheckedAddress
    rw [target56916]
    exact ⟨move56916, price18846⟩
  · unfold CheckedAddress
    rw [target56917]
    exact ⟨move56917, price18837⟩
  · unfold CheckedAddress
    rw [target56918]
    exact ⟨move56918, price18836⟩

end Levine.RankThreeLowCharts.Chart278
