import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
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

private theorem move20160 : moveTest 20160 = true := by kernel_check_true
private theorem target20160 : target (flat 20160) = 3878 := of_decide_eq_true (by kernel_check_true)

private theorem move20161 : moveTest 20161 = true := by kernel_check_true
private theorem target20161 : target (flat 20161) = 3915 := of_decide_eq_true (by kernel_check_true)

private theorem move20162 : moveTest 20162 = true := by kernel_check_true
private theorem target20162 : target (flat 20162) = 3867 := of_decide_eq_true (by kernel_check_true)

private theorem move20163 : moveTest 20163 = true := by kernel_check_true
private theorem target20163 : target (flat 20163) = 3905 := of_decide_eq_true (by kernel_check_true)

private theorem move20164 : moveTest 20164 = true := by kernel_check_true
private theorem target20164 : target (flat 20164) = 3879 := of_decide_eq_true (by kernel_check_true)

private theorem move20165 : moveTest 20165 = true := by kernel_check_true
private theorem target20165 : target (flat 20165) = 3916 := of_decide_eq_true (by kernel_check_true)

private theorem move20166 : moveTest 20166 = true := by kernel_check_true
private theorem target20166 : target (flat 20166) = 3868 := of_decide_eq_true (by kernel_check_true)

private theorem move20167 : moveTest 20167 = true := by kernel_check_true
private theorem target20167 : target (flat 20167) = 3859 := of_decide_eq_true (by kernel_check_true)

private theorem move20168 : moveTest 20168 = true := by kernel_check_true
private theorem target20168 : target (flat 20168) = 3900 := of_decide_eq_true (by kernel_check_true)

private theorem move20169 : moveTest 20169 = true := by kernel_check_true
private theorem target20169 : target (flat 20169) = 3866 := of_decide_eq_true (by kernel_check_true)

private theorem move20170 : moveTest 20170 = true := by kernel_check_true
private theorem target20170 : target (flat 20170) = 3904 := of_decide_eq_true (by kernel_check_true)

private theorem move20171 : moveTest 20171 = true := by kernel_check_true
private theorem target20171 : target (flat 20171) = 3877 := of_decide_eq_true (by kernel_check_true)

private theorem move20172 : moveTest 20172 = true := by kernel_check_true
private theorem target20172 : target (flat 20172) = 3914 := of_decide_eq_true (by kernel_check_true)

private theorem move20173 : moveTest 20173 = true := by kernel_check_true
private theorem target20173 : target (flat 20173) = 3865 := of_decide_eq_true (by kernel_check_true)

private theorem move20174 : moveTest 20174 = true := by kernel_check_true
private theorem target20174 : target (flat 20174) = 3873 := of_decide_eq_true (by kernel_check_true)

private theorem move20175 : moveTest 20175 = true := by kernel_check_true
private theorem target20175 : target (flat 20175) = 3910 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 20160 ≤ a) (hi : a < 20176) :
    CheckedAddress a := by
  have choice : a = 20160 ∨ a = 20161 ∨ a = 20162 ∨ a = 20163 ∨ a = 20164 ∨ a = 20165 ∨ a = 20166 ∨ a = 20167 ∨ a = 20168 ∨ a = 20169 ∨ a = 20170 ∨ a = 20171 ∨ a = 20172 ∨ a = 20173 ∨ a = 20174 ∨ a = 20175 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20160]
    exact ⟨move20160, price3878⟩
  · unfold CheckedAddress
    rw [target20161]
    exact ⟨move20161, price3915⟩
  · unfold CheckedAddress
    rw [target20162]
    exact ⟨move20162, price3867⟩
  · unfold CheckedAddress
    rw [target20163]
    exact ⟨move20163, price3905⟩
  · unfold CheckedAddress
    rw [target20164]
    exact ⟨move20164, price3879⟩
  · unfold CheckedAddress
    rw [target20165]
    exact ⟨move20165, price3916⟩
  · unfold CheckedAddress
    rw [target20166]
    exact ⟨move20166, price3868⟩
  · unfold CheckedAddress
    rw [target20167]
    exact ⟨move20167, price3859⟩
  · unfold CheckedAddress
    rw [target20168]
    exact ⟨move20168, price3900⟩
  · unfold CheckedAddress
    rw [target20169]
    exact ⟨move20169, price3866⟩
  · unfold CheckedAddress
    rw [target20170]
    exact ⟨move20170, price3904⟩
  · unfold CheckedAddress
    rw [target20171]
    exact ⟨move20171, price3877⟩
  · unfold CheckedAddress
    rw [target20172]
    exact ⟨move20172, price3914⟩
  · unfold CheckedAddress
    rw [target20173]
    exact ⟨move20173, price3865⟩
  · unfold CheckedAddress
    rw [target20174]
    exact ⟨move20174, price3873⟩
  · unfold CheckedAddress
    rw [target20175]
    exact ⟨move20175, price3910⟩

end Levine.RankThreeLowCharts.Chart47
