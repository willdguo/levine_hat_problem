import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56879 : moveTest 56879 = true := by kernel_check_true
private theorem target56879 : target (flat 56879) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56880 : moveTest 56880 = true := by kernel_check_true
private theorem target56880 : target (flat 56880) = 18836 := of_decide_eq_true (by kernel_check_true)

private theorem move56881 : moveTest 56881 = true := by kernel_check_true
private theorem target56881 : target (flat 56881) = 18847 := of_decide_eq_true (by kernel_check_true)

private theorem move56882 : moveTest 56882 = true := by kernel_check_true
private theorem target56882 : target (flat 56882) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56883 : moveTest 56883 = true := by kernel_check_true
private theorem target56883 : target (flat 56883) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56884 : moveTest 56884 = true := by kernel_check_true
private theorem target56884 : target (flat 56884) = 18826 := of_decide_eq_true (by kernel_check_true)

private theorem move56885 : moveTest 56885 = true := by kernel_check_true
private theorem target56885 : target (flat 56885) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56886 : moveTest 56886 = true := by kernel_check_true
private theorem target56886 : target (flat 56886) = 18829 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 56879 ≤ a) (hi : a < 56887) :
    CheckedAddress a := by
  have choice : a = 56879 ∨ a = 56880 ∨ a = 56881 ∨ a = 56882 ∨ a = 56883 ∨ a = 56884 ∨ a = 56885 ∨ a = 56886 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56879]
    exact ⟨move56879, price18838⟩
  · unfold CheckedAddress
    rw [target56880]
    exact ⟨move56880, price18836⟩
  · unfold CheckedAddress
    rw [target56881]
    exact ⟨move56881, price18847⟩
  · unfold CheckedAddress
    rw [target56882]
    exact ⟨move56882, price18843⟩
  · unfold CheckedAddress
    rw [target56883]
    exact ⟨move56883, price18840⟩
  · unfold CheckedAddress
    rw [target56884]
    exact ⟨move56884, price18826⟩
  · unfold CheckedAddress
    rw [target56885]
    exact ⟨move56885, price18848⟩
  · unfold CheckedAddress
    rw [target56886]
    exact ⟨move56886, price18829⟩

end Levine.RankThreeLowCharts.Chart278
