import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18899 : moveTest 18899 = true := by kernel_check_true
private theorem target18899 : target (flat 18899) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move18900 : moveTest 18900 = true := by kernel_check_true
private theorem target18900 : target (flat 18900) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move18901 : moveTest 18901 = true := by kernel_check_true
private theorem target18901 : target (flat 18901) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18902 : moveTest 18902 = true := by kernel_check_true
private theorem target18902 : target (flat 18902) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18903 : moveTest 18903 = true := by kernel_check_true
private theorem target18903 : target (flat 18903) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move18904 : moveTest 18904 = true := by kernel_check_true
private theorem target18904 : target (flat 18904) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move18905 : moveTest 18905 = true := by kernel_check_true
private theorem target18905 : target (flat 18905) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move18906 : moveTest 18906 = true := by kernel_check_true
private theorem target18906 : target (flat 18906) = 3270 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 18899 ≤ a) (hi : a < 18907) :
    CheckedAddress a := by
  have choice : a = 18899 ∨ a = 18900 ∨ a = 18901 ∨ a = 18902 ∨ a = 18903 ∨ a = 18904 ∨ a = 18905 ∨ a = 18906 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18899]
    exact ⟨move18899, price3266⟩
  · unfold CheckedAddress
    rw [target18900]
    exact ⟨move18900, price3270⟩
  · unfold CheckedAddress
    rw [target18901]
    exact ⟨move18901, price3269⟩
  · unfold CheckedAddress
    rw [target18902]
    exact ⟨move18902, price3265⟩
  · unfold CheckedAddress
    rw [target18903]
    exact ⟨move18903, price3254⟩
  · unfold CheckedAddress
    rw [target18904]
    exact ⟨move18904, price3266⟩
  · unfold CheckedAddress
    rw [target18905]
    exact ⟨move18905, price3266⟩
  · unfold CheckedAddress
    rw [target18906]
    exact ⟨move18906, price3270⟩

end Levine.RankThreeLowCharts.Chart41
