import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106879 : moveTest 106879 = true := by kernel_check_true
private theorem target106879 : target (flat 106879) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106880 : moveTest 106880 = true := by kernel_check_true
private theorem target106880 : target (flat 106880) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106881 : moveTest 106881 = true := by kernel_check_true
private theorem target106881 : target (flat 106881) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106882 : moveTest 106882 = true := by kernel_check_true
private theorem target106882 : target (flat 106882) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106883 : moveTest 106883 = true := by kernel_check_true
private theorem target106883 : target (flat 106883) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106884 : moveTest 106884 = true := by kernel_check_true
private theorem target106884 : target (flat 106884) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106885 : moveTest 106885 = true := by kernel_check_true
private theorem target106885 : target (flat 106885) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106886 : moveTest 106886 = true := by kernel_check_true
private theorem target106886 : target (flat 106886) = 45338 := of_decide_eq_true (by kernel_check_true)

theorem moves34 (a : ℕ) (lo : 106879 ≤ a) (hi : a < 106887) :
    CheckedAddress a := by
  have choice : a = 106879 ∨ a = 106880 ∨ a = 106881 ∨ a = 106882 ∨ a = 106883 ∨ a = 106884 ∨ a = 106885 ∨ a = 106886 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106879]
    exact ⟨move106879, price45344⟩
  · unfold CheckedAddress
    rw [target106880]
    exact ⟨move106880, price45336⟩
  · unfold CheckedAddress
    rw [target106881]
    exact ⟨move106881, price45347⟩
  · unfold CheckedAddress
    rw [target106882]
    exact ⟨move106882, price45339⟩
  · unfold CheckedAddress
    rw [target106883]
    exact ⟨move106883, price45327⟩
  · unfold CheckedAddress
    rw [target106884]
    exact ⟨move106884, price45346⟩
  · unfold CheckedAddress
    rw [target106885]
    exact ⟨move106885, price45344⟩
  · unfold CheckedAddress
    rw [target106886]
    exact ⟨move106886, price45338⟩

end Levine.RankThreeLowCharts.Chart1037
