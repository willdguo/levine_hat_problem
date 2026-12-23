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

private theorem move49885 : moveTest 49885 = true := by kernel_check_true
private theorem target49885 : target (flat 49885) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49886 : moveTest 49886 = true := by kernel_check_true
private theorem target49886 : target (flat 49886) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49887 : moveTest 49887 = true := by kernel_check_true
private theorem target49887 : target (flat 49887) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49888 : moveTest 49888 = true := by kernel_check_true
private theorem target49888 : target (flat 49888) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49889 : moveTest 49889 = true := by kernel_check_true
private theorem target49889 : target (flat 49889) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move49890 : moveTest 49890 = true := by kernel_check_true
private theorem target49890 : target (flat 49890) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49891 : moveTest 49891 = true := by kernel_check_true
private theorem target49891 : target (flat 49891) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49892 : moveTest 49892 = true := by kernel_check_true
private theorem target49892 : target (flat 49892) = 17100 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 49885 ≤ a) (hi : a < 49893) :
    CheckedAddress a := by
  have choice : a = 49885 ∨ a = 49886 ∨ a = 49887 ∨ a = 49888 ∨ a = 49889 ∨ a = 49890 ∨ a = 49891 ∨ a = 49892 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49885]
    exact ⟨move49885, price17100⟩
  · unfold CheckedAddress
    rw [target49886]
    exact ⟨move49886, price17101⟩
  · unfold CheckedAddress
    rw [target49887]
    exact ⟨move49887, price17101⟩
  · unfold CheckedAddress
    rw [target49888]
    exact ⟨move49888, price17092⟩
  · unfold CheckedAddress
    rw [target49889]
    exact ⟨move49889, price17103⟩
  · unfold CheckedAddress
    rw [target49890]
    exact ⟨move49890, price17099⟩
  · unfold CheckedAddress
    rw [target49891]
    exact ⟨move49891, price17096⟩
  · unfold CheckedAddress
    rw [target49892]
    exact ⟨move49892, price17100⟩

end Levine.RankThreeLowCharts.Chart242
