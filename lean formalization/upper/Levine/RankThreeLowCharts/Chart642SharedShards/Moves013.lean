import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88953 : moveTest 88953 = true := by kernel_check_true
private theorem target88953 : target (flat 88953) = 36281 := of_decide_eq_true (by kernel_check_true)

private theorem move88954 : moveTest 88954 = true := by kernel_check_true
private theorem target88954 : target (flat 88954) = 36271 := of_decide_eq_true (by kernel_check_true)

private theorem move88955 : moveTest 88955 = true := by kernel_check_true
private theorem target88955 : target (flat 88955) = 36272 := of_decide_eq_true (by kernel_check_true)

private theorem move88956 : moveTest 88956 = true := by kernel_check_true
private theorem target88956 : target (flat 88956) = 36235 := of_decide_eq_true (by kernel_check_true)

private theorem move88957 : moveTest 88957 = true := by kernel_check_true
private theorem target88957 : target (flat 88957) = 36235 := of_decide_eq_true (by kernel_check_true)

private theorem move88958 : moveTest 88958 = true := by kernel_check_true
private theorem target88958 : target (flat 88958) = 36237 := of_decide_eq_true (by kernel_check_true)

private theorem move88959 : moveTest 88959 = true := by kernel_check_true
private theorem target88959 : target (flat 88959) = 36252 := of_decide_eq_true (by kernel_check_true)

private theorem move88960 : moveTest 88960 = true := by kernel_check_true
private theorem target88960 : target (flat 88960) = 36252 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 88953 ≤ a) (hi : a < 88961) :
    CheckedAddress a := by
  have choice : a = 88953 ∨ a = 88954 ∨ a = 88955 ∨ a = 88956 ∨ a = 88957 ∨ a = 88958 ∨ a = 88959 ∨ a = 88960 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88953]
    exact ⟨move88953, price36281⟩
  · unfold CheckedAddress
    rw [target88954]
    exact ⟨move88954, price36271⟩
  · unfold CheckedAddress
    rw [target88955]
    exact ⟨move88955, price36272⟩
  · unfold CheckedAddress
    rw [target88956]
    exact ⟨move88956, price36235⟩
  · unfold CheckedAddress
    rw [target88957]
    exact ⟨move88957, price36235⟩
  · unfold CheckedAddress
    rw [target88958]
    exact ⟨move88958, price36237⟩
  · unfold CheckedAddress
    rw [target88959]
    exact ⟨move88959, price36252⟩
  · unfold CheckedAddress
    rw [target88960]
    exact ⟨move88960, price36252⟩

end Levine.RankThreeLowCharts.Chart642
