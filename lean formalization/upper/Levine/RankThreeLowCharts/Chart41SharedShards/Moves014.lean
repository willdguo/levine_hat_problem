import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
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

private theorem move18979 : moveTest 18979 = true := by kernel_check_true
private theorem target18979 : target (flat 18979) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move18980 : moveTest 18980 = true := by kernel_check_true
private theorem target18980 : target (flat 18980) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18981 : moveTest 18981 = true := by kernel_check_true
private theorem target18981 : target (flat 18981) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18982 : moveTest 18982 = true := by kernel_check_true
private theorem target18982 : target (flat 18982) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18983 : moveTest 18983 = true := by kernel_check_true
private theorem target18983 : target (flat 18983) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18984 : moveTest 18984 = true := by kernel_check_true
private theorem target18984 : target (flat 18984) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18985 : moveTest 18985 = true := by kernel_check_true
private theorem target18985 : target (flat 18985) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18986 : moveTest 18986 = true := by kernel_check_true
private theorem target18986 : target (flat 18986) = 3255 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 18979 ≤ a) (hi : a < 18987) :
    CheckedAddress a := by
  have choice : a = 18979 ∨ a = 18980 ∨ a = 18981 ∨ a = 18982 ∨ a = 18983 ∨ a = 18984 ∨ a = 18985 ∨ a = 18986 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18979]
    exact ⟨move18979, price3259⟩
  · unfold CheckedAddress
    rw [target18980]
    exact ⟨move18980, price3269⟩
  · unfold CheckedAddress
    rw [target18981]
    exact ⟨move18981, price3265⟩
  · unfold CheckedAddress
    rw [target18982]
    exact ⟨move18982, price3265⟩
  · unfold CheckedAddress
    rw [target18983]
    exact ⟨move18983, price3261⟩
  · unfold CheckedAddress
    rw [target18984]
    exact ⟨move18984, price3267⟩
  · unfold CheckedAddress
    rw [target18985]
    exact ⟨move18985, price3267⟩
  · unfold CheckedAddress
    rw [target18986]
    exact ⟨move18986, price3255⟩

end Levine.RankThreeLowCharts.Chart41
