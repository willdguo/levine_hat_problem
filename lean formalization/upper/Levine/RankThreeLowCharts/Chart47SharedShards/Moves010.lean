import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20176 : moveTest 20176 = true := by kernel_check_true
private theorem target20176 : target (flat 20176) = 3861 := of_decide_eq_true (by kernel_check_true)

private theorem move20177 : moveTest 20177 = true := by kernel_check_true
private theorem target20177 : target (flat 20177) = 3880 := of_decide_eq_true (by kernel_check_true)

private theorem move20178 : moveTest 20178 = true := by kernel_check_true
private theorem target20178 : target (flat 20178) = 3917 := of_decide_eq_true (by kernel_check_true)

private theorem move20179 : moveTest 20179 = true := by kernel_check_true
private theorem target20179 : target (flat 20179) = 3872 := of_decide_eq_true (by kernel_check_true)

private theorem move20180 : moveTest 20180 = true := by kernel_check_true
private theorem target20180 : target (flat 20180) = 3909 := of_decide_eq_true (by kernel_check_true)

private theorem move20181 : moveTest 20181 = true := by kernel_check_true
private theorem target20181 : target (flat 20181) = 3852 := of_decide_eq_true (by kernel_check_true)

private theorem move20182 : moveTest 20182 = true := by kernel_check_true
private theorem target20182 : target (flat 20182) = 3894 := of_decide_eq_true (by kernel_check_true)

private theorem move20183 : moveTest 20183 = true := by kernel_check_true
private theorem target20183 : target (flat 20183) = 3870 := of_decide_eq_true (by kernel_check_true)

private theorem move20184 : moveTest 20184 = true := by kernel_check_true
private theorem target20184 : target (flat 20184) = 3907 := of_decide_eq_true (by kernel_check_true)

private theorem move20185 : moveTest 20185 = true := by kernel_check_true
private theorem target20185 : target (flat 20185) = 3860 := of_decide_eq_true (by kernel_check_true)

private theorem move20186 : moveTest 20186 = true := by kernel_check_true
private theorem target20186 : target (flat 20186) = 3901 := of_decide_eq_true (by kernel_check_true)

private theorem move20187 : moveTest 20187 = true := by kernel_check_true
private theorem target20187 : target (flat 20187) = 3849 := of_decide_eq_true (by kernel_check_true)

private theorem move20188 : moveTest 20188 = true := by kernel_check_true
private theorem target20188 : target (flat 20188) = 3891 := of_decide_eq_true (by kernel_check_true)

private theorem move20189 : moveTest 20189 = true := by kernel_check_true
private theorem target20189 : target (flat 20189) = 3875 := of_decide_eq_true (by kernel_check_true)

private theorem move20190 : moveTest 20190 = true := by kernel_check_true
private theorem target20190 : target (flat 20190) = 3912 := of_decide_eq_true (by kernel_check_true)

private theorem move20191 : moveTest 20191 = true := by kernel_check_true
private theorem target20191 : target (flat 20191) = 3863 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 20176 ≤ a) (hi : a < 20192) :
    CheckedAddress a := by
  have choice : a = 20176 ∨ a = 20177 ∨ a = 20178 ∨ a = 20179 ∨ a = 20180 ∨ a = 20181 ∨ a = 20182 ∨ a = 20183 ∨ a = 20184 ∨ a = 20185 ∨ a = 20186 ∨ a = 20187 ∨ a = 20188 ∨ a = 20189 ∨ a = 20190 ∨ a = 20191 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20176]
    exact ⟨move20176, price3861⟩
  · unfold CheckedAddress
    rw [target20177]
    exact ⟨move20177, price3880⟩
  · unfold CheckedAddress
    rw [target20178]
    exact ⟨move20178, price3917⟩
  · unfold CheckedAddress
    rw [target20179]
    exact ⟨move20179, price3872⟩
  · unfold CheckedAddress
    rw [target20180]
    exact ⟨move20180, price3909⟩
  · unfold CheckedAddress
    rw [target20181]
    exact ⟨move20181, price3852⟩
  · unfold CheckedAddress
    rw [target20182]
    exact ⟨move20182, price3894⟩
  · unfold CheckedAddress
    rw [target20183]
    exact ⟨move20183, price3870⟩
  · unfold CheckedAddress
    rw [target20184]
    exact ⟨move20184, price3907⟩
  · unfold CheckedAddress
    rw [target20185]
    exact ⟨move20185, price3860⟩
  · unfold CheckedAddress
    rw [target20186]
    exact ⟨move20186, price3901⟩
  · unfold CheckedAddress
    rw [target20187]
    exact ⟨move20187, price3849⟩
  · unfold CheckedAddress
    rw [target20188]
    exact ⟨move20188, price3891⟩
  · unfold CheckedAddress
    rw [target20189]
    exact ⟨move20189, price3875⟩
  · unfold CheckedAddress
    rw [target20190]
    exact ⟨move20190, price3912⟩
  · unfold CheckedAddress
    rw [target20191]
    exact ⟨move20191, price3863⟩

end Levine.RankThreeLowCharts.Chart47
