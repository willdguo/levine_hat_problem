import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86418 : moveTest 86418 = true := by kernel_check_true
private theorem target86418 : target (flat 86418) = 35041 := of_decide_eq_true (by kernel_check_true)

private theorem move86419 : moveTest 86419 = true := by kernel_check_true
private theorem target86419 : target (flat 86419) = 35063 := of_decide_eq_true (by kernel_check_true)

private theorem move86420 : moveTest 86420 = true := by kernel_check_true
private theorem target86420 : target (flat 86420) = 35058 := of_decide_eq_true (by kernel_check_true)

private theorem move86421 : moveTest 86421 = true := by kernel_check_true
private theorem target86421 : target (flat 86421) = 35044 := of_decide_eq_true (by kernel_check_true)

private theorem move86422 : moveTest 86422 = true := by kernel_check_true
private theorem target86422 : target (flat 86422) = 35056 := of_decide_eq_true (by kernel_check_true)

private theorem move86423 : moveTest 86423 = true := by kernel_check_true
private theorem target86423 : target (flat 86423) = 35068 := of_decide_eq_true (by kernel_check_true)

private theorem move86424 : moveTest 86424 = true := by kernel_check_true
private theorem target86424 : target (flat 86424) = 35064 := of_decide_eq_true (by kernel_check_true)

private theorem move86425 : moveTest 86425 = true := by kernel_check_true
private theorem target86425 : target (flat 86425) = 35049 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 86418 ≤ a) (hi : a < 86426) :
    CheckedAddress a := by
  have choice : a = 86418 ∨ a = 86419 ∨ a = 86420 ∨ a = 86421 ∨ a = 86422 ∨ a = 86423 ∨ a = 86424 ∨ a = 86425 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86418]
    exact ⟨move86418, price35041⟩
  · unfold CheckedAddress
    rw [target86419]
    exact ⟨move86419, price35063⟩
  · unfold CheckedAddress
    rw [target86420]
    exact ⟨move86420, price35058⟩
  · unfold CheckedAddress
    rw [target86421]
    exact ⟨move86421, price35044⟩
  · unfold CheckedAddress
    rw [target86422]
    exact ⟨move86422, price35056⟩
  · unfold CheckedAddress
    rw [target86423]
    exact ⟨move86423, price35068⟩
  · unfold CheckedAddress
    rw [target86424]
    exact ⟨move86424, price35064⟩
  · unfold CheckedAddress
    rw [target86425]
    exact ⟨move86425, price35049⟩

end Levine.RankThreeLowCharts.Chart613
