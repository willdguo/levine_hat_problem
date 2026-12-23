import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106887 : moveTest 106887 = true := by kernel_check_true
private theorem target106887 : target (flat 106887) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106888 : moveTest 106888 = true := by kernel_check_true
private theorem target106888 : target (flat 106888) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106889 : moveTest 106889 = true := by kernel_check_true
private theorem target106889 : target (flat 106889) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106890 : moveTest 106890 = true := by kernel_check_true
private theorem target106890 : target (flat 106890) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106891 : moveTest 106891 = true := by kernel_check_true
private theorem target106891 : target (flat 106891) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106892 : moveTest 106892 = true := by kernel_check_true
private theorem target106892 : target (flat 106892) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106893 : moveTest 106893 = true := by kernel_check_true
private theorem target106893 : target (flat 106893) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106894 : moveTest 106894 = true := by kernel_check_true
private theorem target106894 : target (flat 106894) = 45324 := of_decide_eq_true (by kernel_check_true)

theorem moves35 (a : ℕ) (lo : 106887 ≤ a) (hi : a < 106895) :
    CheckedAddress a := by
  have choice : a = 106887 ∨ a = 106888 ∨ a = 106889 ∨ a = 106890 ∨ a = 106891 ∨ a = 106892 ∨ a = 106893 ∨ a = 106894 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106887]
    exact ⟨move106887, price45325⟩
  · unfold CheckedAddress
    rw [target106888]
    exact ⟨move106888, price45328⟩
  · unfold CheckedAddress
    rw [target106889]
    exact ⟨move106889, price45342⟩
  · unfold CheckedAddress
    rw [target106890]
    exact ⟨move106890, price45329⟩
  · unfold CheckedAddress
    rw [target106891]
    exact ⟨move106891, price45345⟩
  · unfold CheckedAddress
    rw [target106892]
    exact ⟨move106892, price45349⟩
  · unfold CheckedAddress
    rw [target106893]
    exact ⟨move106893, price45326⟩
  · unfold CheckedAddress
    rw [target106894]
    exact ⟨move106894, price45324⟩

end Levine.RankThreeLowCharts.Chart1037
