import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56895 : moveTest 56895 = true := by kernel_check_true
private theorem target56895 : target (flat 56895) = 18845 := of_decide_eq_true (by kernel_check_true)

private theorem move56896 : moveTest 56896 = true := by kernel_check_true
private theorem target56896 : target (flat 56896) = 18849 := of_decide_eq_true (by kernel_check_true)

private theorem move56897 : moveTest 56897 = true := by kernel_check_true
private theorem target56897 : target (flat 56897) = 18846 := of_decide_eq_true (by kernel_check_true)

private theorem move56898 : moveTest 56898 = true := by kernel_check_true
private theorem target56898 : target (flat 56898) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56899 : moveTest 56899 = true := by kernel_check_true
private theorem target56899 : target (flat 56899) = 18837 := of_decide_eq_true (by kernel_check_true)

private theorem move56900 : moveTest 56900 = true := by kernel_check_true
private theorem target56900 : target (flat 56900) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56901 : moveTest 56901 = true := by kernel_check_true
private theorem target56901 : target (flat 56901) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56902 : moveTest 56902 = true := by kernel_check_true
private theorem target56902 : target (flat 56902) = 18824 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 56895 ≤ a) (hi : a < 56903) :
    CheckedAddress a := by
  have choice : a = 56895 ∨ a = 56896 ∨ a = 56897 ∨ a = 56898 ∨ a = 56899 ∨ a = 56900 ∨ a = 56901 ∨ a = 56902 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56895]
    exact ⟨move56895, price18845⟩
  · unfold CheckedAddress
    rw [target56896]
    exact ⟨move56896, price18849⟩
  · unfold CheckedAddress
    rw [target56897]
    exact ⟨move56897, price18846⟩
  · unfold CheckedAddress
    rw [target56898]
    exact ⟨move56898, price18835⟩
  · unfold CheckedAddress
    rw [target56899]
    exact ⟨move56899, price18837⟩
  · unfold CheckedAddress
    rw [target56900]
    exact ⟨move56900, price18843⟩
  · unfold CheckedAddress
    rw [target56901]
    exact ⟨move56901, price18844⟩
  · unfold CheckedAddress
    rw [target56902]
    exact ⟨move56902, price18824⟩

end Levine.RankThreeLowCharts.Chart278
