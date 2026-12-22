import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18883 : moveTest 18883 = true := by kernel_check_true
private theorem target18883 : target (flat 18883) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18884 : moveTest 18884 = true := by kernel_check_true
private theorem target18884 : target (flat 18884) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move18885 : moveTest 18885 = true := by kernel_check_true
private theorem target18885 : target (flat 18885) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18886 : moveTest 18886 = true := by kernel_check_true
private theorem target18886 : target (flat 18886) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18887 : moveTest 18887 = true := by kernel_check_true
private theorem target18887 : target (flat 18887) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18888 : moveTest 18888 = true := by kernel_check_true
private theorem target18888 : target (flat 18888) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move18889 : moveTest 18889 = true := by kernel_check_true
private theorem target18889 : target (flat 18889) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18890 : moveTest 18890 = true := by kernel_check_true
private theorem target18890 : target (flat 18890) = 3256 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 18883 ≤ a) (hi : a < 18891) :
    CheckedAddress a := by
  have choice : a = 18883 ∨ a = 18884 ∨ a = 18885 ∨ a = 18886 ∨ a = 18887 ∨ a = 18888 ∨ a = 18889 ∨ a = 18890 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18883]
    exact ⟨move18883, price3268⟩
  · unfold CheckedAddress
    rw [target18884]
    exact ⟨move18884, price3273⟩
  · unfold CheckedAddress
    rw [target18885]
    exact ⟨move18885, price3255⟩
  · unfold CheckedAddress
    rw [target18886]
    exact ⟨move18886, price3267⟩
  · unfold CheckedAddress
    rw [target18887]
    exact ⟨move18887, price3267⟩
  · unfold CheckedAddress
    rw [target18888]
    exact ⟨move18888, price3250⟩
  · unfold CheckedAddress
    rw [target18889]
    exact ⟨move18889, price3256⟩
  · unfold CheckedAddress
    rw [target18890]
    exact ⟨move18890, price3256⟩

end Levine.RankThreeLowCharts.Chart41
