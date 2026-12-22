import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18931 : moveTest 18931 = true := by kernel_check_true
private theorem target18931 : target (flat 18931) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18932 : moveTest 18932 = true := by kernel_check_true
private theorem target18932 : target (flat 18932) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move18933 : moveTest 18933 = true := by kernel_check_true
private theorem target18933 : target (flat 18933) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18934 : moveTest 18934 = true := by kernel_check_true
private theorem target18934 : target (flat 18934) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18935 : moveTest 18935 = true := by kernel_check_true
private theorem target18935 : target (flat 18935) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18936 : moveTest 18936 = true := by kernel_check_true
private theorem target18936 : target (flat 18936) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18937 : moveTest 18937 = true := by kernel_check_true
private theorem target18937 : target (flat 18937) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18938 : moveTest 18938 = true := by kernel_check_true
private theorem target18938 : target (flat 18938) = 3267 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 18931 ≤ a) (hi : a < 18939) :
    CheckedAddress a := by
  have choice : a = 18931 ∨ a = 18932 ∨ a = 18933 ∨ a = 18934 ∨ a = 18935 ∨ a = 18936 ∨ a = 18937 ∨ a = 18938 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18931]
    exact ⟨move18931, price3268⟩
  · unfold CheckedAddress
    rw [target18932]
    exact ⟨move18932, price3259⟩
  · unfold CheckedAddress
    rw [target18933]
    exact ⟨move18933, price3269⟩
  · unfold CheckedAddress
    rw [target18934]
    exact ⟨move18934, price3265⟩
  · unfold CheckedAddress
    rw [target18935]
    exact ⟨move18935, price3265⟩
  · unfold CheckedAddress
    rw [target18936]
    exact ⟨move18936, price3261⟩
  · unfold CheckedAddress
    rw [target18937]
    exact ⟨move18937, price3267⟩
  · unfold CheckedAddress
    rw [target18938]
    exact ⟨move18938, price3267⟩

end Levine.RankThreeLowCharts.Chart41
