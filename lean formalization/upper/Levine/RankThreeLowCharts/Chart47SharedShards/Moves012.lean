import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20208 : moveTest 20208 = true := by kernel_check_true
private theorem target20208 : target (flat 20208) = 3869 := of_decide_eq_true (by kernel_check_true)

private theorem move20209 : moveTest 20209 = true := by kernel_check_true
private theorem target20209 : target (flat 20209) = 3906 := of_decide_eq_true (by kernel_check_true)

private theorem move20210 : moveTest 20210 = true := by kernel_check_true
private theorem target20210 : target (flat 20210) = 3848 := of_decide_eq_true (by kernel_check_true)

private theorem move20211 : moveTest 20211 = true := by kernel_check_true
private theorem target20211 : target (flat 20211) = 3890 := of_decide_eq_true (by kernel_check_true)

private theorem move20212 : moveTest 20212 = true := by kernel_check_true
private theorem target20212 : target (flat 20212) = 3869 := of_decide_eq_true (by kernel_check_true)

private theorem move20213 : moveTest 20213 = true := by kernel_check_true
private theorem target20213 : target (flat 20213) = 3906 := of_decide_eq_true (by kernel_check_true)

private theorem move20214 : moveTest 20214 = true := by kernel_check_true
private theorem target20214 : target (flat 20214) = 3858 := of_decide_eq_true (by kernel_check_true)

private theorem move20215 : moveTest 20215 = true := by kernel_check_true
private theorem target20215 : target (flat 20215) = 3848 := of_decide_eq_true (by kernel_check_true)

private theorem move20216 : moveTest 20216 = true := by kernel_check_true
private theorem target20216 : target (flat 20216) = 3890 := of_decide_eq_true (by kernel_check_true)

private theorem move20217 : moveTest 20217 = true := by kernel_check_true
private theorem target20217 : target (flat 20217) = 3877 := of_decide_eq_true (by kernel_check_true)

private theorem move20218 : moveTest 20218 = true := by kernel_check_true
private theorem target20218 : target (flat 20218) = 3914 := of_decide_eq_true (by kernel_check_true)

private theorem move20219 : moveTest 20219 = true := by kernel_check_true
private theorem target20219 : target (flat 20219) = 3865 := of_decide_eq_true (by kernel_check_true)

private theorem move20220 : moveTest 20220 = true := by kernel_check_true
private theorem target20220 : target (flat 20220) = 3876 := of_decide_eq_true (by kernel_check_true)

private theorem move20221 : moveTest 20221 = true := by kernel_check_true
private theorem target20221 : target (flat 20221) = 3913 := of_decide_eq_true (by kernel_check_true)

private theorem move20222 : moveTest 20222 = true := by kernel_check_true
private theorem target20222 : target (flat 20222) = 3876 := of_decide_eq_true (by kernel_check_true)

private theorem move20223 : moveTest 20223 = true := by kernel_check_true
private theorem target20223 : target (flat 20223) = 3913 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 20208 ≤ a) (hi : a < 20224) :
    CheckedAddress a := by
  have choice : a = 20208 ∨ a = 20209 ∨ a = 20210 ∨ a = 20211 ∨ a = 20212 ∨ a = 20213 ∨ a = 20214 ∨ a = 20215 ∨ a = 20216 ∨ a = 20217 ∨ a = 20218 ∨ a = 20219 ∨ a = 20220 ∨ a = 20221 ∨ a = 20222 ∨ a = 20223 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20208]
    exact ⟨move20208, price3869⟩
  · unfold CheckedAddress
    rw [target20209]
    exact ⟨move20209, price3906⟩
  · unfold CheckedAddress
    rw [target20210]
    exact ⟨move20210, price3848⟩
  · unfold CheckedAddress
    rw [target20211]
    exact ⟨move20211, price3890⟩
  · unfold CheckedAddress
    rw [target20212]
    exact ⟨move20212, price3869⟩
  · unfold CheckedAddress
    rw [target20213]
    exact ⟨move20213, price3906⟩
  · unfold CheckedAddress
    rw [target20214]
    exact ⟨move20214, price3858⟩
  · unfold CheckedAddress
    rw [target20215]
    exact ⟨move20215, price3848⟩
  · unfold CheckedAddress
    rw [target20216]
    exact ⟨move20216, price3890⟩
  · unfold CheckedAddress
    rw [target20217]
    exact ⟨move20217, price3877⟩
  · unfold CheckedAddress
    rw [target20218]
    exact ⟨move20218, price3914⟩
  · unfold CheckedAddress
    rw [target20219]
    exact ⟨move20219, price3865⟩
  · unfold CheckedAddress
    rw [target20220]
    exact ⟨move20220, price3876⟩
  · unfold CheckedAddress
    rw [target20221]
    exact ⟨move20221, price3913⟩
  · unfold CheckedAddress
    rw [target20222]
    exact ⟨move20222, price3876⟩
  · unfold CheckedAddress
    rw [target20223]
    exact ⟨move20223, price3913⟩

end Levine.RankThreeLowCharts.Chart47
