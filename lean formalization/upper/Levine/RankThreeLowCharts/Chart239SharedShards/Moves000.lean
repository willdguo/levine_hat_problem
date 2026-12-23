import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48392 : moveTest 48392 = true := by kernel_check_true
private theorem target48392 : target (flat 48392) = 16974 := of_decide_eq_true (by kernel_check_true)

private theorem move48393 : moveTest 48393 = true := by kernel_check_true
private theorem target48393 : target (flat 48393) = 16974 := of_decide_eq_true (by kernel_check_true)

private theorem move48394 : moveTest 48394 = true := by kernel_check_true
private theorem target48394 : target (flat 48394) = 16973 := of_decide_eq_true (by kernel_check_true)

private theorem move48395 : moveTest 48395 = true := by kernel_check_true
private theorem target48395 : target (flat 48395) = 16940 := of_decide_eq_true (by kernel_check_true)

private theorem move48396 : moveTest 48396 = true := by kernel_check_true
private theorem target48396 : target (flat 48396) = 16984 := of_decide_eq_true (by kernel_check_true)

private theorem move48397 : moveTest 48397 = true := by kernel_check_true
private theorem target48397 : target (flat 48397) = 16983 := of_decide_eq_true (by kernel_check_true)

private theorem move48398 : moveTest 48398 = true := by kernel_check_true
private theorem target48398 : target (flat 48398) = 16973 := of_decide_eq_true (by kernel_check_true)

private theorem move48399 : moveTest 48399 = true := by kernel_check_true
private theorem target48399 : target (flat 48399) = 16983 := of_decide_eq_true (by kernel_check_true)

private theorem move48400 : moveTest 48400 = true := by kernel_check_true
private theorem target48400 : target (flat 48400) = 16984 := of_decide_eq_true (by kernel_check_true)

private theorem move48401 : moveTest 48401 = true := by kernel_check_true
private theorem target48401 : target (flat 48401) = 16937 := of_decide_eq_true (by kernel_check_true)

private theorem move48402 : moveTest 48402 = true := by kernel_check_true
private theorem target48402 : target (flat 48402) = 16978 := of_decide_eq_true (by kernel_check_true)

private theorem move48403 : moveTest 48403 = true := by kernel_check_true
private theorem target48403 : target (flat 48403) = 16966 := of_decide_eq_true (by kernel_check_true)

private theorem move48404 : moveTest 48404 = true := by kernel_check_true
private theorem target48404 : target (flat 48404) = 16978 := of_decide_eq_true (by kernel_check_true)

private theorem move48405 : moveTest 48405 = true := by kernel_check_true
private theorem target48405 : target (flat 48405) = 16966 := of_decide_eq_true (by kernel_check_true)

private theorem move48406 : moveTest 48406 = true := by kernel_check_true
private theorem target48406 : target (flat 48406) = 16969 := of_decide_eq_true (by kernel_check_true)

private theorem move48407 : moveTest 48407 = true := by kernel_check_true
private theorem target48407 : target (flat 48407) = 16969 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 48392 ≤ a) (hi : a < 48408) :
    CheckedAddress a := by
  have choice : a = 48392 ∨ a = 48393 ∨ a = 48394 ∨ a = 48395 ∨ a = 48396 ∨ a = 48397 ∨ a = 48398 ∨ a = 48399 ∨ a = 48400 ∨ a = 48401 ∨ a = 48402 ∨ a = 48403 ∨ a = 48404 ∨ a = 48405 ∨ a = 48406 ∨ a = 48407 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48392]
    exact ⟨move48392, price16974⟩
  · unfold CheckedAddress
    rw [target48393]
    exact ⟨move48393, price16974⟩
  · unfold CheckedAddress
    rw [target48394]
    exact ⟨move48394, price16973⟩
  · unfold CheckedAddress
    rw [target48395]
    exact ⟨move48395, price16940⟩
  · unfold CheckedAddress
    rw [target48396]
    exact ⟨move48396, price16984⟩
  · unfold CheckedAddress
    rw [target48397]
    exact ⟨move48397, price16983⟩
  · unfold CheckedAddress
    rw [target48398]
    exact ⟨move48398, price16973⟩
  · unfold CheckedAddress
    rw [target48399]
    exact ⟨move48399, price16983⟩
  · unfold CheckedAddress
    rw [target48400]
    exact ⟨move48400, price16984⟩
  · unfold CheckedAddress
    rw [target48401]
    exact ⟨move48401, price16937⟩
  · unfold CheckedAddress
    rw [target48402]
    exact ⟨move48402, price16978⟩
  · unfold CheckedAddress
    rw [target48403]
    exact ⟨move48403, price16966⟩
  · unfold CheckedAddress
    rw [target48404]
    exact ⟨move48404, price16978⟩
  · unfold CheckedAddress
    rw [target48405]
    exact ⟨move48405, price16966⟩
  · unfold CheckedAddress
    rw [target48406]
    exact ⟨move48406, price16969⟩
  · unfold CheckedAddress
    rw [target48407]
    exact ⟨move48407, price16969⟩

end Levine.RankThreeLowCharts.Chart239
