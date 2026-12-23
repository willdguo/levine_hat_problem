import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98949 : moveTest 98949 = true := by kernel_check_true
private theorem target98949 : target (flat 98949) = 42238 := of_decide_eq_true (by kernel_check_true)

private theorem move98950 : moveTest 98950 = true := by kernel_check_true
private theorem target98950 : target (flat 98950) = 42226 := of_decide_eq_true (by kernel_check_true)

private theorem move98951 : moveTest 98951 = true := by kernel_check_true
private theorem target98951 : target (flat 98951) = 42228 := of_decide_eq_true (by kernel_check_true)

private theorem move98952 : moveTest 98952 = true := by kernel_check_true
private theorem target98952 : target (flat 98952) = 42214 := of_decide_eq_true (by kernel_check_true)

private theorem move98953 : moveTest 98953 = true := by kernel_check_true
private theorem target98953 : target (flat 98953) = 42234 := of_decide_eq_true (by kernel_check_true)

private theorem move98954 : moveTest 98954 = true := by kernel_check_true
private theorem target98954 : target (flat 98954) = 42231 := of_decide_eq_true (by kernel_check_true)

private theorem move98955 : moveTest 98955 = true := by kernel_check_true
private theorem target98955 : target (flat 98955) = 42229 := of_decide_eq_true (by kernel_check_true)

private theorem move98956 : moveTest 98956 = true := by kernel_check_true
private theorem target98956 : target (flat 98956) = 42241 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 98949 ≤ a) (hi : a < 98957) :
    CheckedAddress a := by
  have choice : a = 98949 ∨ a = 98950 ∨ a = 98951 ∨ a = 98952 ∨ a = 98953 ∨ a = 98954 ∨ a = 98955 ∨ a = 98956 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98949]
    exact ⟨move98949, price42238⟩
  · unfold CheckedAddress
    rw [target98950]
    exact ⟨move98950, price42226⟩
  · unfold CheckedAddress
    rw [target98951]
    exact ⟨move98951, price42228⟩
  · unfold CheckedAddress
    rw [target98952]
    exact ⟨move98952, price42214⟩
  · unfold CheckedAddress
    rw [target98953]
    exact ⟨move98953, price42234⟩
  · unfold CheckedAddress
    rw [target98954]
    exact ⟨move98954, price42231⟩
  · unfold CheckedAddress
    rw [target98955]
    exact ⟨move98955, price42229⟩
  · unfold CheckedAddress
    rw [target98956]
    exact ⟨move98956, price42241⟩

end Levine.RankThreeLowCharts.Chart842
