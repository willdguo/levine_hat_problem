import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56919 : moveTest 56919 = true := by kernel_check_true
private theorem target56919 : target (flat 56919) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56920 : moveTest 56920 = true := by kernel_check_true
private theorem target56920 : target (flat 56920) = 18847 := of_decide_eq_true (by kernel_check_true)

private theorem move56921 : moveTest 56921 = true := by kernel_check_true
private theorem target56921 : target (flat 56921) = 18839 := of_decide_eq_true (by kernel_check_true)

private theorem move56922 : moveTest 56922 = true := by kernel_check_true
private theorem target56922 : target (flat 56922) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56923 : moveTest 56923 = true := by kernel_check_true
private theorem target56923 : target (flat 56923) = 18831 := of_decide_eq_true (by kernel_check_true)

private theorem move56924 : moveTest 56924 = true := by kernel_check_true
private theorem target56924 : target (flat 56924) = 18831 := of_decide_eq_true (by kernel_check_true)

private theorem move56925 : moveTest 56925 = true := by kernel_check_true
private theorem target56925 : target (flat 56925) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56926 : moveTest 56926 = true := by kernel_check_true
private theorem target56926 : target (flat 56926) = 18839 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 56919 ≤ a) (hi : a < 56927) :
    CheckedAddress a := by
  have choice : a = 56919 ∨ a = 56920 ∨ a = 56921 ∨ a = 56922 ∨ a = 56923 ∨ a = 56924 ∨ a = 56925 ∨ a = 56926 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56919]
    exact ⟨move56919, price18838⟩
  · unfold CheckedAddress
    rw [target56920]
    exact ⟨move56920, price18847⟩
  · unfold CheckedAddress
    rw [target56921]
    exact ⟨move56921, price18839⟩
  · unfold CheckedAddress
    rw [target56922]
    exact ⟨move56922, price18823⟩
  · unfold CheckedAddress
    rw [target56923]
    exact ⟨move56923, price18831⟩
  · unfold CheckedAddress
    rw [target56924]
    exact ⟨move56924, price18831⟩
  · unfold CheckedAddress
    rw [target56925]
    exact ⟨move56925, price18823⟩
  · unfold CheckedAddress
    rw [target56926]
    exact ⟨move56926, price18839⟩

end Levine.RankThreeLowCharts.Chart278
