import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56887 : moveTest 56887 = true := by kernel_check_true
private theorem target56887 : target (flat 56887) = 18828 := of_decide_eq_true (by kernel_check_true)

private theorem move56888 : moveTest 56888 = true := by kernel_check_true
private theorem target56888 : target (flat 56888) = 18824 := of_decide_eq_true (by kernel_check_true)

private theorem move56889 : moveTest 56889 = true := by kernel_check_true
private theorem target56889 : target (flat 56889) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56890 : moveTest 56890 = true := by kernel_check_true
private theorem target56890 : target (flat 56890) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56891 : moveTest 56891 = true := by kernel_check_true
private theorem target56891 : target (flat 56891) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56892 : moveTest 56892 = true := by kernel_check_true
private theorem target56892 : target (flat 56892) = 18827 := of_decide_eq_true (by kernel_check_true)

private theorem move56893 : moveTest 56893 = true := by kernel_check_true
private theorem target56893 : target (flat 56893) = 18842 := of_decide_eq_true (by kernel_check_true)

private theorem move56894 : moveTest 56894 = true := by kernel_check_true
private theorem target56894 : target (flat 56894) = 18825 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 56887 ≤ a) (hi : a < 56895) :
    CheckedAddress a := by
  have choice : a = 56887 ∨ a = 56888 ∨ a = 56889 ∨ a = 56890 ∨ a = 56891 ∨ a = 56892 ∨ a = 56893 ∨ a = 56894 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56887]
    exact ⟨move56887, price18828⟩
  · unfold CheckedAddress
    rw [target56888]
    exact ⟨move56888, price18824⟩
  · unfold CheckedAddress
    rw [target56889]
    exact ⟨move56889, price18830⟩
  · unfold CheckedAddress
    rw [target56890]
    exact ⟨move56890, price18844⟩
  · unfold CheckedAddress
    rw [target56891]
    exact ⟨move56891, price18841⟩
  · unfold CheckedAddress
    rw [target56892]
    exact ⟨move56892, price18827⟩
  · unfold CheckedAddress
    rw [target56893]
    exact ⟨move56893, price18842⟩
  · unfold CheckedAddress
    rw [target56894]
    exact ⟨move56894, price18825⟩

end Levine.RankThreeLowCharts.Chart278
