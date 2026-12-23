import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98957 : moveTest 98957 = true := by kernel_check_true
private theorem target98957 : target (flat 98957) = 42224 := of_decide_eq_true (by kernel_check_true)

private theorem move98958 : moveTest 98958 = true := by kernel_check_true
private theorem target98958 : target (flat 98958) = 42232 := of_decide_eq_true (by kernel_check_true)

private theorem move98959 : moveTest 98959 = true := by kernel_check_true
private theorem target98959 : target (flat 98959) = 42216 := of_decide_eq_true (by kernel_check_true)

private theorem move98960 : moveTest 98960 = true := by kernel_check_true
private theorem target98960 : target (flat 98960) = 42236 := of_decide_eq_true (by kernel_check_true)

private theorem move98961 : moveTest 98961 = true := by kernel_check_true
private theorem target98961 : target (flat 98961) = 42230 := of_decide_eq_true (by kernel_check_true)

private theorem move98962 : moveTest 98962 = true := by kernel_check_true
private theorem target98962 : target (flat 98962) = 42215 := of_decide_eq_true (by kernel_check_true)

private theorem move98963 : moveTest 98963 = true := by kernel_check_true
private theorem target98963 : target (flat 98963) = 42235 := of_decide_eq_true (by kernel_check_true)

private theorem move98964 : moveTest 98964 = true := by kernel_check_true
private theorem target98964 : target (flat 98964) = 42243 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 98957 ≤ a) (hi : a < 98965) :
    CheckedAddress a := by
  have choice : a = 98957 ∨ a = 98958 ∨ a = 98959 ∨ a = 98960 ∨ a = 98961 ∨ a = 98962 ∨ a = 98963 ∨ a = 98964 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98957]
    exact ⟨move98957, price42224⟩
  · unfold CheckedAddress
    rw [target98958]
    exact ⟨move98958, price42232⟩
  · unfold CheckedAddress
    rw [target98959]
    exact ⟨move98959, price42216⟩
  · unfold CheckedAddress
    rw [target98960]
    exact ⟨move98960, price42236⟩
  · unfold CheckedAddress
    rw [target98961]
    exact ⟨move98961, price42230⟩
  · unfold CheckedAddress
    rw [target98962]
    exact ⟨move98962, price42215⟩
  · unfold CheckedAddress
    rw [target98963]
    exact ⟨move98963, price42235⟩
  · unfold CheckedAddress
    rw [target98964]
    exact ⟨move98964, price42243⟩

end Levine.RankThreeLowCharts.Chart842
