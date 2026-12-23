import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106983 : moveTest 106983 = true := by kernel_check_true
private theorem target106983 : target (flat 106983) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106984 : moveTest 106984 = true := by kernel_check_true
private theorem target106984 : target (flat 106984) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106985 : moveTest 106985 = true := by kernel_check_true
private theorem target106985 : target (flat 106985) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106986 : moveTest 106986 = true := by kernel_check_true
private theorem target106986 : target (flat 106986) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106987 : moveTest 106987 = true := by kernel_check_true
private theorem target106987 : target (flat 106987) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106988 : moveTest 106988 = true := by kernel_check_true
private theorem target106988 : target (flat 106988) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106989 : moveTest 106989 = true := by kernel_check_true
private theorem target106989 : target (flat 106989) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106990 : moveTest 106990 = true := by kernel_check_true
private theorem target106990 : target (flat 106990) = 45347 := of_decide_eq_true (by kernel_check_true)

theorem moves47 (a : ℕ) (lo : 106983 ≤ a) (hi : a < 106991) :
    CheckedAddress a := by
  have choice : a = 106983 ∨ a = 106984 ∨ a = 106985 ∨ a = 106986 ∨ a = 106987 ∨ a = 106988 ∨ a = 106989 ∨ a = 106990 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106983]
    exact ⟨move106983, price45347⟩
  · unfold CheckedAddress
    rw [target106984]
    exact ⟨move106984, price45334⟩
  · unfold CheckedAddress
    rw [target106985]
    exact ⟨move106985, price45344⟩
  · unfold CheckedAddress
    rw [target106986]
    exact ⟨move106986, price45328⟩
  · unfold CheckedAddress
    rw [target106987]
    exact ⟨move106987, price45345⟩
  · unfold CheckedAddress
    rw [target106988]
    exact ⟨move106988, price45331⟩
  · unfold CheckedAddress
    rw [target106989]
    exact ⟨move106989, price45343⟩
  · unfold CheckedAddress
    rw [target106990]
    exact ⟨move106990, price45347⟩

end Levine.RankThreeLowCharts.Chart1037
