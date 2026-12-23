import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34298 : moveTest 34298 = true := by kernel_check_true
private theorem target34298 : target (flat 34298) = 10867 := of_decide_eq_true (by kernel_check_true)

private theorem move34299 : moveTest 34299 = true := by kernel_check_true
private theorem target34299 : target (flat 34299) = 10897 := of_decide_eq_true (by kernel_check_true)

private theorem move34300 : moveTest 34300 = true := by kernel_check_true
private theorem target34300 : target (flat 34300) = 10896 := of_decide_eq_true (by kernel_check_true)

private theorem move34301 : moveTest 34301 = true := by kernel_check_true
private theorem target34301 : target (flat 34301) = 10896 := of_decide_eq_true (by kernel_check_true)

private theorem move34302 : moveTest 34302 = true := by kernel_check_true
private theorem target34302 : target (flat 34302) = 10936 := of_decide_eq_true (by kernel_check_true)

private theorem move34303 : moveTest 34303 = true := by kernel_check_true
private theorem target34303 : target (flat 34303) = 10935 := of_decide_eq_true (by kernel_check_true)

private theorem move34304 : moveTest 34304 = true := by kernel_check_true
private theorem target34304 : target (flat 34304) = 10935 := of_decide_eq_true (by kernel_check_true)

private theorem move34305 : moveTest 34305 = true := by kernel_check_true
private theorem target34305 : target (flat 34305) = 10924 := of_decide_eq_true (by kernel_check_true)

private theorem move34306 : moveTest 34306 = true := by kernel_check_true
private theorem target34306 : target (flat 34306) = 10924 := of_decide_eq_true (by kernel_check_true)

private theorem move34307 : moveTest 34307 = true := by kernel_check_true
private theorem target34307 : target (flat 34307) = 10919 := of_decide_eq_true (by kernel_check_true)

private theorem move34308 : moveTest 34308 = true := by kernel_check_true
private theorem target34308 : target (flat 34308) = 10900 := of_decide_eq_true (by kernel_check_true)

private theorem move34309 : moveTest 34309 = true := by kernel_check_true
private theorem target34309 : target (flat 34309) = 10866 := of_decide_eq_true (by kernel_check_true)

private theorem move34310 : moveTest 34310 = true := by kernel_check_true
private theorem target34310 : target (flat 34310) = 10895 := of_decide_eq_true (by kernel_check_true)

private theorem move34311 : moveTest 34311 = true := by kernel_check_true
private theorem target34311 : target (flat 34311) = 10895 := of_decide_eq_true (by kernel_check_true)

private theorem move34312 : moveTest 34312 = true := by kernel_check_true
private theorem target34312 : target (flat 34312) = 10934 := of_decide_eq_true (by kernel_check_true)

private theorem move34313 : moveTest 34313 = true := by kernel_check_true
private theorem target34313 : target (flat 34313) = 10923 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 34298 ≤ a) (hi : a < 34314) :
    CheckedAddress a := by
  have choice : a = 34298 ∨ a = 34299 ∨ a = 34300 ∨ a = 34301 ∨ a = 34302 ∨ a = 34303 ∨ a = 34304 ∨ a = 34305 ∨ a = 34306 ∨ a = 34307 ∨ a = 34308 ∨ a = 34309 ∨ a = 34310 ∨ a = 34311 ∨ a = 34312 ∨ a = 34313 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34298]
    exact ⟨move34298, price10867⟩
  · unfold CheckedAddress
    rw [target34299]
    exact ⟨move34299, price10897⟩
  · unfold CheckedAddress
    rw [target34300]
    exact ⟨move34300, price10896⟩
  · unfold CheckedAddress
    rw [target34301]
    exact ⟨move34301, price10896⟩
  · unfold CheckedAddress
    rw [target34302]
    exact ⟨move34302, price10936⟩
  · unfold CheckedAddress
    rw [target34303]
    exact ⟨move34303, price10935⟩
  · unfold CheckedAddress
    rw [target34304]
    exact ⟨move34304, price10935⟩
  · unfold CheckedAddress
    rw [target34305]
    exact ⟨move34305, price10924⟩
  · unfold CheckedAddress
    rw [target34306]
    exact ⟨move34306, price10924⟩
  · unfold CheckedAddress
    rw [target34307]
    exact ⟨move34307, price10919⟩
  · unfold CheckedAddress
    rw [target34308]
    exact ⟨move34308, price10900⟩
  · unfold CheckedAddress
    rw [target34309]
    exact ⟨move34309, price10866⟩
  · unfold CheckedAddress
    rw [target34310]
    exact ⟨move34310, price10895⟩
  · unfold CheckedAddress
    rw [target34311]
    exact ⟨move34311, price10895⟩
  · unfold CheckedAddress
    rw [target34312]
    exact ⟨move34312, price10934⟩
  · unfold CheckedAddress
    rw [target34313]
    exact ⟨move34313, price10923⟩

end Levine.RankThreeLowCharts.Chart103
