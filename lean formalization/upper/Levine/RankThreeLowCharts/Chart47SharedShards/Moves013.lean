import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20224 : moveTest 20224 = true := by kernel_check_true
private theorem target20224 : target (flat 20224) = 3854 := of_decide_eq_true (by kernel_check_true)

private theorem move20225 : moveTest 20225 = true := by kernel_check_true
private theorem target20225 : target (flat 20225) = 3896 := of_decide_eq_true (by kernel_check_true)

private theorem move20226 : moveTest 20226 = true := by kernel_check_true
private theorem target20226 : target (flat 20226) = 3864 := of_decide_eq_true (by kernel_check_true)

private theorem move20227 : moveTest 20227 = true := by kernel_check_true
private theorem target20227 : target (flat 20227) = 3903 := of_decide_eq_true (by kernel_check_true)

private theorem move20228 : moveTest 20228 = true := by kernel_check_true
private theorem target20228 : target (flat 20228) = 3864 := of_decide_eq_true (by kernel_check_true)

private theorem move20229 : moveTest 20229 = true := by kernel_check_true
private theorem target20229 : target (flat 20229) = 3903 := of_decide_eq_true (by kernel_check_true)

private theorem move20230 : moveTest 20230 = true := by kernel_check_true
private theorem target20230 : target (flat 20230) = 3851 := of_decide_eq_true (by kernel_check_true)

private theorem move20231 : moveTest 20231 = true := by kernel_check_true
private theorem target20231 : target (flat 20231) = 3893 := of_decide_eq_true (by kernel_check_true)

private theorem move20232 : moveTest 20232 = true := by kernel_check_true
private theorem target20232 : target (flat 20232) = 3878 := of_decide_eq_true (by kernel_check_true)

private theorem move20233 : moveTest 20233 = true := by kernel_check_true
private theorem target20233 : target (flat 20233) = 3915 := of_decide_eq_true (by kernel_check_true)

private theorem move20234 : moveTest 20234 = true := by kernel_check_true
private theorem target20234 : target (flat 20234) = 3867 := of_decide_eq_true (by kernel_check_true)

private theorem move20235 : moveTest 20235 = true := by kernel_check_true
private theorem target20235 : target (flat 20235) = 3905 := of_decide_eq_true (by kernel_check_true)

private theorem move20236 : moveTest 20236 = true := by kernel_check_true
private theorem target20236 : target (flat 20236) = 3879 := of_decide_eq_true (by kernel_check_true)

private theorem move20237 : moveTest 20237 = true := by kernel_check_true
private theorem target20237 : target (flat 20237) = 3916 := of_decide_eq_true (by kernel_check_true)

private theorem move20238 : moveTest 20238 = true := by kernel_check_true
private theorem target20238 : target (flat 20238) = 3868 := of_decide_eq_true (by kernel_check_true)

private theorem move20239 : moveTest 20239 = true := by kernel_check_true
private theorem target20239 : target (flat 20239) = 3877 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 20224 ≤ a) (hi : a < 20240) :
    CheckedAddress a := by
  have choice : a = 20224 ∨ a = 20225 ∨ a = 20226 ∨ a = 20227 ∨ a = 20228 ∨ a = 20229 ∨ a = 20230 ∨ a = 20231 ∨ a = 20232 ∨ a = 20233 ∨ a = 20234 ∨ a = 20235 ∨ a = 20236 ∨ a = 20237 ∨ a = 20238 ∨ a = 20239 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20224]
    exact ⟨move20224, price3854⟩
  · unfold CheckedAddress
    rw [target20225]
    exact ⟨move20225, price3896⟩
  · unfold CheckedAddress
    rw [target20226]
    exact ⟨move20226, price3864⟩
  · unfold CheckedAddress
    rw [target20227]
    exact ⟨move20227, price3903⟩
  · unfold CheckedAddress
    rw [target20228]
    exact ⟨move20228, price3864⟩
  · unfold CheckedAddress
    rw [target20229]
    exact ⟨move20229, price3903⟩
  · unfold CheckedAddress
    rw [target20230]
    exact ⟨move20230, price3851⟩
  · unfold CheckedAddress
    rw [target20231]
    exact ⟨move20231, price3893⟩
  · unfold CheckedAddress
    rw [target20232]
    exact ⟨move20232, price3878⟩
  · unfold CheckedAddress
    rw [target20233]
    exact ⟨move20233, price3915⟩
  · unfold CheckedAddress
    rw [target20234]
    exact ⟨move20234, price3867⟩
  · unfold CheckedAddress
    rw [target20235]
    exact ⟨move20235, price3905⟩
  · unfold CheckedAddress
    rw [target20236]
    exact ⟨move20236, price3879⟩
  · unfold CheckedAddress
    rw [target20237]
    exact ⟨move20237, price3916⟩
  · unfold CheckedAddress
    rw [target20238]
    exact ⟨move20238, price3868⟩
  · unfold CheckedAddress
    rw [target20239]
    exact ⟨move20239, price3877⟩

end Levine.RankThreeLowCharts.Chart47
