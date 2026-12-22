import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18971 : moveTest 18971 = true := by kernel_check_true
private theorem target18971 : target (flat 18971) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18972 : moveTest 18972 = true := by kernel_check_true
private theorem target18972 : target (flat 18972) = 3252 := of_decide_eq_true (by kernel_check_true)

private theorem move18973 : moveTest 18973 = true := by kernel_check_true
private theorem target18973 : target (flat 18973) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18974 : moveTest 18974 = true := by kernel_check_true
private theorem target18974 : target (flat 18974) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18975 : moveTest 18975 = true := by kernel_check_true
private theorem target18975 : target (flat 18975) = 3264 := of_decide_eq_true (by kernel_check_true)

private theorem move18976 : moveTest 18976 = true := by kernel_check_true
private theorem target18976 : target (flat 18976) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18977 : moveTest 18977 = true := by kernel_check_true
private theorem target18977 : target (flat 18977) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move18978 : moveTest 18978 = true := by kernel_check_true
private theorem target18978 : target (flat 18978) = 3268 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 18971 ≤ a) (hi : a < 18979) :
    CheckedAddress a := by
  have choice : a = 18971 ∨ a = 18972 ∨ a = 18973 ∨ a = 18974 ∨ a = 18975 ∨ a = 18976 ∨ a = 18977 ∨ a = 18978 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18971]
    exact ⟨move18971, price3257⟩
  · unfold CheckedAddress
    rw [target18972]
    exact ⟨move18972, price3252⟩
  · unfold CheckedAddress
    rw [target18973]
    exact ⟨move18973, price3255⟩
  · unfold CheckedAddress
    rw [target18974]
    exact ⟨move18974, price3255⟩
  · unfold CheckedAddress
    rw [target18975]
    exact ⟨move18975, price3264⟩
  · unfold CheckedAddress
    rw [target18976]
    exact ⟨move18976, price3268⟩
  · unfold CheckedAddress
    rw [target18977]
    exact ⟨move18977, price3259⟩
  · unfold CheckedAddress
    rw [target18978]
    exact ⟨move18978, price3268⟩

end Levine.RankThreeLowCharts.Chart41
