import Levine.RankThreeLowCharts.Chart391SharedShards.Input
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66347 : moveTest 66347 = true := by kernel_check_true
private theorem target66347 : target (flat 66347) = 23293 := of_decide_eq_true (by kernel_check_true)

private theorem move66348 : moveTest 66348 = true := by kernel_check_true
private theorem target66348 : target (flat 66348) = 23296 := of_decide_eq_true (by kernel_check_true)

private theorem move66349 : moveTest 66349 = true := by kernel_check_true
private theorem target66349 : target (flat 66349) = 23256 := of_decide_eq_true (by kernel_check_true)

private theorem move66350 : moveTest 66350 = true := by kernel_check_true
private theorem target66350 : target (flat 66350) = 23274 := of_decide_eq_true (by kernel_check_true)

private theorem move66351 : moveTest 66351 = true := by kernel_check_true
private theorem target66351 : target (flat 66351) = 23269 := of_decide_eq_true (by kernel_check_true)

private theorem move66352 : moveTest 66352 = true := by kernel_check_true
private theorem target66352 : target (flat 66352) = 23278 := of_decide_eq_true (by kernel_check_true)

private theorem move66353 : moveTest 66353 = true := by kernel_check_true
private theorem target66353 : target (flat 66353) = 23264 := of_decide_eq_true (by kernel_check_true)

private theorem move66354 : moveTest 66354 = true := by kernel_check_true
private theorem target66354 : target (flat 66354) = 23308 := of_decide_eq_true (by kernel_check_true)

private theorem move66355 : moveTest 66355 = true := by kernel_check_true
private theorem target66355 : target (flat 66355) = 23306 := of_decide_eq_true (by kernel_check_true)

private theorem move66356 : moveTest 66356 = true := by kernel_check_true
private theorem target66356 : target (flat 66356) = 23262 := of_decide_eq_true (by kernel_check_true)

private theorem move66357 : moveTest 66357 = true := by kernel_check_true
private theorem target66357 : target (flat 66357) = 23311 := of_decide_eq_true (by kernel_check_true)

private theorem move66358 : moveTest 66358 = true := by kernel_check_true
private theorem target66358 : target (flat 66358) = 23294 := of_decide_eq_true (by kernel_check_true)

private theorem move66359 : moveTest 66359 = true := by kernel_check_true
private theorem target66359 : target (flat 66359) = 23304 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 66347 ≤ a) (hi : a < 66360) :
    CheckedAddress a := by
  have choice : a = 66347 ∨ a = 66348 ∨ a = 66349 ∨ a = 66350 ∨ a = 66351 ∨ a = 66352 ∨ a = 66353 ∨ a = 66354 ∨ a = 66355 ∨ a = 66356 ∨ a = 66357 ∨ a = 66358 ∨ a = 66359 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66347]
    exact ⟨move66347, price23293⟩
  · unfold CheckedAddress
    rw [target66348]
    exact ⟨move66348, price23296⟩
  · unfold CheckedAddress
    rw [target66349]
    exact ⟨move66349, price23256⟩
  · unfold CheckedAddress
    rw [target66350]
    exact ⟨move66350, price23274⟩
  · unfold CheckedAddress
    rw [target66351]
    exact ⟨move66351, price23269⟩
  · unfold CheckedAddress
    rw [target66352]
    exact ⟨move66352, price23278⟩
  · unfold CheckedAddress
    rw [target66353]
    exact ⟨move66353, price23264⟩
  · unfold CheckedAddress
    rw [target66354]
    exact ⟨move66354, price23308⟩
  · unfold CheckedAddress
    rw [target66355]
    exact ⟨move66355, price23306⟩
  · unfold CheckedAddress
    rw [target66356]
    exact ⟨move66356, price23262⟩
  · unfold CheckedAddress
    rw [target66357]
    exact ⟨move66357, price23311⟩
  · unfold CheckedAddress
    rw [target66358]
    exact ⟨move66358, price23294⟩
  · unfold CheckedAddress
    rw [target66359]
    exact ⟨move66359, price23304⟩

end Levine.RankThreeLowCharts.Chart391
