import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30887 : moveTest 30887 = true := by kernel_check_true
private theorem target30887 : target (flat 30887) = 9304 := of_decide_eq_true (by kernel_check_true)

private theorem move30888 : moveTest 30888 = true := by kernel_check_true
private theorem target30888 : target (flat 30888) = 9314 := of_decide_eq_true (by kernel_check_true)

private theorem move30889 : moveTest 30889 = true := by kernel_check_true
private theorem target30889 : target (flat 30889) = 9321 := of_decide_eq_true (by kernel_check_true)

private theorem move30890 : moveTest 30890 = true := by kernel_check_true
private theorem target30890 : target (flat 30890) = 9323 := of_decide_eq_true (by kernel_check_true)

private theorem move30891 : moveTest 30891 = true := by kernel_check_true
private theorem target30891 : target (flat 30891) = 9313 := of_decide_eq_true (by kernel_check_true)

private theorem move30892 : moveTest 30892 = true := by kernel_check_true
private theorem target30892 : target (flat 30892) = 9307 := of_decide_eq_true (by kernel_check_true)

private theorem move30893 : moveTest 30893 = true := by kernel_check_true
private theorem target30893 : target (flat 30893) = 9336 := of_decide_eq_true (by kernel_check_true)

private theorem move30894 : moveTest 30894 = true := by kernel_check_true
private theorem target30894 : target (flat 30894) = 9327 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 30887 ≤ a) (hi : a < 30895) :
    CheckedAddress a := by
  have choice : a = 30887 ∨ a = 30888 ∨ a = 30889 ∨ a = 30890 ∨ a = 30891 ∨ a = 30892 ∨ a = 30893 ∨ a = 30894 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30887]
    exact ⟨move30887, price9304⟩
  · unfold CheckedAddress
    rw [target30888]
    exact ⟨move30888, price9314⟩
  · unfold CheckedAddress
    rw [target30889]
    exact ⟨move30889, price9321⟩
  · unfold CheckedAddress
    rw [target30890]
    exact ⟨move30890, price9323⟩
  · unfold CheckedAddress
    rw [target30891]
    exact ⟨move30891, price9313⟩
  · unfold CheckedAddress
    rw [target30892]
    exact ⟨move30892, price9307⟩
  · unfold CheckedAddress
    rw [target30893]
    exact ⟨move30893, price9336⟩
  · unfold CheckedAddress
    rw [target30894]
    exact ⟨move30894, price9327⟩

end Levine.RankThreeLowCharts.Chart85
