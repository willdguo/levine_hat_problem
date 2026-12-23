import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106919 : moveTest 106919 = true := by kernel_check_true
private theorem target106919 : target (flat 106919) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106920 : moveTest 106920 = true := by kernel_check_true
private theorem target106920 : target (flat 106920) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106921 : moveTest 106921 = true := by kernel_check_true
private theorem target106921 : target (flat 106921) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106922 : moveTest 106922 = true := by kernel_check_true
private theorem target106922 : target (flat 106922) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106923 : moveTest 106923 = true := by kernel_check_true
private theorem target106923 : target (flat 106923) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106924 : moveTest 106924 = true := by kernel_check_true
private theorem target106924 : target (flat 106924) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106925 : moveTest 106925 = true := by kernel_check_true
private theorem target106925 : target (flat 106925) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106926 : moveTest 106926 = true := by kernel_check_true
private theorem target106926 : target (flat 106926) = 45330 := of_decide_eq_true (by kernel_check_true)

theorem moves39 (a : ℕ) (lo : 106919 ≤ a) (hi : a < 106927) :
    CheckedAddress a := by
  have choice : a = 106919 ∨ a = 106920 ∨ a = 106921 ∨ a = 106922 ∨ a = 106923 ∨ a = 106924 ∨ a = 106925 ∨ a = 106926 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106919]
    exact ⟨move106919, price45328⟩
  · unfold CheckedAddress
    rw [target106920]
    exact ⟨move106920, price45332⟩
  · unfold CheckedAddress
    rw [target106921]
    exact ⟨move106921, price45328⟩
  · unfold CheckedAddress
    rw [target106922]
    exact ⟨move106922, price45325⟩
  · unfold CheckedAddress
    rw [target106923]
    exact ⟨move106923, price45342⟩
  · unfold CheckedAddress
    rw [target106924]
    exact ⟨move106924, price45340⟩
  · unfold CheckedAddress
    rw [target106925]
    exact ⟨move106925, price45332⟩
  · unfold CheckedAddress
    rw [target106926]
    exact ⟨move106926, price45330⟩

end Levine.RankThreeLowCharts.Chart1037
