import Levine.RankThreeLowCharts.Chart1272SharedShards.Input
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup007

namespace Levine.RankThreeLowCharts.Chart1272
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move111889 : moveTest 111889 = true := by kernel_check_true
private theorem target111889 : target (flat 111889) = 47910 := of_decide_eq_true (by kernel_check_true)

private theorem move111890 : moveTest 111890 = true := by kernel_check_true
private theorem target111890 : target (flat 111890) = 47869 := of_decide_eq_true (by kernel_check_true)

private theorem move111891 : moveTest 111891 = true := by kernel_check_true
private theorem target111891 : target (flat 111891) = 47859 := of_decide_eq_true (by kernel_check_true)

private theorem move111892 : moveTest 111892 = true := by kernel_check_true
private theorem target111892 : target (flat 111892) = 47860 := of_decide_eq_true (by kernel_check_true)

private theorem move111893 : moveTest 111893 = true := by kernel_check_true
private theorem target111893 : target (flat 111893) = 47857 := of_decide_eq_true (by kernel_check_true)

private theorem move111894 : moveTest 111894 = true := by kernel_check_true
private theorem target111894 : target (flat 111894) = 47964 := of_decide_eq_true (by kernel_check_true)

private theorem move111895 : moveTest 111895 = true := by kernel_check_true
private theorem target111895 : target (flat 111895) = 47978 := of_decide_eq_true (by kernel_check_true)

private theorem move111896 : moveTest 111896 = true := by kernel_check_true
private theorem target111896 : target (flat 111896) = 47980 := of_decide_eq_true (by kernel_check_true)

private theorem move111897 : moveTest 111897 = true := by kernel_check_true
private theorem target111897 : target (flat 111897) = 47957 := of_decide_eq_true (by kernel_check_true)

private theorem move111898 : moveTest 111898 = true := by kernel_check_true
private theorem target111898 : target (flat 111898) = 47858 := of_decide_eq_true (by kernel_check_true)

private theorem move111899 : moveTest 111899 = true := by kernel_check_true
private theorem target111899 : target (flat 111899) = 47965 := of_decide_eq_true (by kernel_check_true)

private theorem move111900 : moveTest 111900 = true := by kernel_check_true
private theorem target111900 : target (flat 111900) = 47979 := of_decide_eq_true (by kernel_check_true)

private theorem move111901 : moveTest 111901 = true := by kernel_check_true
private theorem target111901 : target (flat 111901) = 47981 := of_decide_eq_true (by kernel_check_true)

private theorem move111902 : moveTest 111902 = true := by kernel_check_true
private theorem target111902 : target (flat 111902) = 47958 := of_decide_eq_true (by kernel_check_true)

private theorem move111903 : moveTest 111903 = true := by kernel_check_true
private theorem target111903 : target (flat 111903) = 47959 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 111889 ≤ a) (hi : a < 111904) :
    CheckedAddress a := by
  have choice : a = 111889 ∨ a = 111890 ∨ a = 111891 ∨ a = 111892 ∨ a = 111893 ∨ a = 111894 ∨ a = 111895 ∨ a = 111896 ∨ a = 111897 ∨ a = 111898 ∨ a = 111899 ∨ a = 111900 ∨ a = 111901 ∨ a = 111902 ∨ a = 111903 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111889]
    exact ⟨move111889, price47910⟩
  · unfold CheckedAddress
    rw [target111890]
    exact ⟨move111890, price47869⟩
  · unfold CheckedAddress
    rw [target111891]
    exact ⟨move111891, price47859⟩
  · unfold CheckedAddress
    rw [target111892]
    exact ⟨move111892, price47860⟩
  · unfold CheckedAddress
    rw [target111893]
    exact ⟨move111893, price47857⟩
  · unfold CheckedAddress
    rw [target111894]
    exact ⟨move111894, price47964⟩
  · unfold CheckedAddress
    rw [target111895]
    exact ⟨move111895, price47978⟩
  · unfold CheckedAddress
    rw [target111896]
    exact ⟨move111896, price47980⟩
  · unfold CheckedAddress
    rw [target111897]
    exact ⟨move111897, price47957⟩
  · unfold CheckedAddress
    rw [target111898]
    exact ⟨move111898, price47858⟩
  · unfold CheckedAddress
    rw [target111899]
    exact ⟨move111899, price47965⟩
  · unfold CheckedAddress
    rw [target111900]
    exact ⟨move111900, price47979⟩
  · unfold CheckedAddress
    rw [target111901]
    exact ⟨move111901, price47981⟩
  · unfold CheckedAddress
    rw [target111902]
    exact ⟨move111902, price47958⟩
  · unfold CheckedAddress
    rw [target111903]
    exact ⟨move111903, price47959⟩

end Levine.RankThreeLowCharts.Chart1272
