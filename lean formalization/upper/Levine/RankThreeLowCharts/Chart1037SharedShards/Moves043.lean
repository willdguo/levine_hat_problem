import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106951 : moveTest 106951 = true := by kernel_check_true
private theorem target106951 : target (flat 106951) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106952 : moveTest 106952 = true := by kernel_check_true
private theorem target106952 : target (flat 106952) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106953 : moveTest 106953 = true := by kernel_check_true
private theorem target106953 : target (flat 106953) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106954 : moveTest 106954 = true := by kernel_check_true
private theorem target106954 : target (flat 106954) = 45335 := of_decide_eq_true (by kernel_check_true)

private theorem move106955 : moveTest 106955 = true := by kernel_check_true
private theorem target106955 : target (flat 106955) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106956 : moveTest 106956 = true := by kernel_check_true
private theorem target106956 : target (flat 106956) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106957 : moveTest 106957 = true := by kernel_check_true
private theorem target106957 : target (flat 106957) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106958 : moveTest 106958 = true := by kernel_check_true
private theorem target106958 : target (flat 106958) = 45341 := of_decide_eq_true (by kernel_check_true)

theorem moves43 (a : ℕ) (lo : 106951 ≤ a) (hi : a < 106959) :
    CheckedAddress a := by
  have choice : a = 106951 ∨ a = 106952 ∨ a = 106953 ∨ a = 106954 ∨ a = 106955 ∨ a = 106956 ∨ a = 106957 ∨ a = 106958 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106951]
    exact ⟨move106951, price45344⟩
  · unfold CheckedAddress
    rw [target106952]
    exact ⟨move106952, price45346⟩
  · unfold CheckedAddress
    rw [target106953]
    exact ⟨move106953, price45345⟩
  · unfold CheckedAddress
    rw [target106954]
    exact ⟨move106954, price45335⟩
  · unfold CheckedAddress
    rw [target106955]
    exact ⟨move106955, price45345⟩
  · unfold CheckedAddress
    rw [target106956]
    exact ⟨move106956, price45326⟩
  · unfold CheckedAddress
    rw [target106957]
    exact ⟨move106957, price45324⟩
  · unfold CheckedAddress
    rw [target106958]
    exact ⟨move106958, price45341⟩

end Levine.RankThreeLowCharts.Chart1037
