import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106895 : moveTest 106895 = true := by kernel_check_true
private theorem target106895 : target (flat 106895) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106896 : moveTest 106896 = true := by kernel_check_true
private theorem target106896 : target (flat 106896) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106897 : moveTest 106897 = true := by kernel_check_true
private theorem target106897 : target (flat 106897) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106898 : moveTest 106898 = true := by kernel_check_true
private theorem target106898 : target (flat 106898) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106899 : moveTest 106899 = true := by kernel_check_true
private theorem target106899 : target (flat 106899) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106900 : moveTest 106900 = true := by kernel_check_true
private theorem target106900 : target (flat 106900) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106901 : moveTest 106901 = true := by kernel_check_true
private theorem target106901 : target (flat 106901) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106902 : moveTest 106902 = true := by kernel_check_true
private theorem target106902 : target (flat 106902) = 45343 := of_decide_eq_true (by kernel_check_true)

theorem moves36 (a : ℕ) (lo : 106895 ≤ a) (hi : a < 106903) :
    CheckedAddress a := by
  have choice : a = 106895 ∨ a = 106896 ∨ a = 106897 ∨ a = 106898 ∨ a = 106899 ∨ a = 106900 ∨ a = 106901 ∨ a = 106902 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106895]
    exact ⟨move106895, price45341⟩
  · unfold CheckedAddress
    rw [target106896]
    exact ⟨move106896, price45337⟩
  · unfold CheckedAddress
    rw [target106897]
    exact ⟨move106897, price45347⟩
  · unfold CheckedAddress
    rw [target106898]
    exact ⟨move106898, price45336⟩
  · unfold CheckedAddress
    rw [target106899]
    exact ⟨move106899, price45344⟩
  · unfold CheckedAddress
    rw [target106900]
    exact ⟨move106900, price45346⟩
  · unfold CheckedAddress
    rw [target106901]
    exact ⟨move106901, price45334⟩
  · unfold CheckedAddress
    rw [target106902]
    exact ⟨move106902, price45343⟩

end Levine.RankThreeLowCharts.Chart1037
