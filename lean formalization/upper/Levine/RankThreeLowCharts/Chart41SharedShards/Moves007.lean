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

private theorem move18923 : moveTest 18923 = true := by kernel_check_true
private theorem target18923 : target (flat 18923) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18924 : moveTest 18924 = true := by kernel_check_true
private theorem target18924 : target (flat 18924) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18925 : moveTest 18925 = true := by kernel_check_true
private theorem target18925 : target (flat 18925) = 3252 := of_decide_eq_true (by kernel_check_true)

private theorem move18926 : moveTest 18926 = true := by kernel_check_true
private theorem target18926 : target (flat 18926) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18927 : moveTest 18927 = true := by kernel_check_true
private theorem target18927 : target (flat 18927) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18928 : moveTest 18928 = true := by kernel_check_true
private theorem target18928 : target (flat 18928) = 3264 := of_decide_eq_true (by kernel_check_true)

private theorem move18929 : moveTest 18929 = true := by kernel_check_true
private theorem target18929 : target (flat 18929) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18930 : moveTest 18930 = true := by kernel_check_true
private theorem target18930 : target (flat 18930) = 3259 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 18923 ≤ a) (hi : a < 18931) :
    CheckedAddress a := by
  have choice : a = 18923 ∨ a = 18924 ∨ a = 18925 ∨ a = 18926 ∨ a = 18927 ∨ a = 18928 ∨ a = 18929 ∨ a = 18930 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18923]
    exact ⟨move18923, price3268⟩
  · unfold CheckedAddress
    rw [target18924]
    exact ⟨move18924, price3257⟩
  · unfold CheckedAddress
    rw [target18925]
    exact ⟨move18925, price3252⟩
  · unfold CheckedAddress
    rw [target18926]
    exact ⟨move18926, price3255⟩
  · unfold CheckedAddress
    rw [target18927]
    exact ⟨move18927, price3255⟩
  · unfold CheckedAddress
    rw [target18928]
    exact ⟨move18928, price3264⟩
  · unfold CheckedAddress
    rw [target18929]
    exact ⟨move18929, price3268⟩
  · unfold CheckedAddress
    rw [target18930]
    exact ⟨move18930, price3259⟩

end Levine.RankThreeLowCharts.Chart41
