import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114979 : moveTest 114979 = true := by kernel_check_true
private theorem target114979 : target (flat 114979) = 50186 := of_decide_eq_true (by kernel_check_true)

private theorem move114980 : moveTest 114980 = true := by kernel_check_true
private theorem target114980 : target (flat 114980) = 50182 := of_decide_eq_true (by kernel_check_true)

private theorem move114981 : moveTest 114981 = true := by kernel_check_true
private theorem target114981 : target (flat 114981) = 50184 := of_decide_eq_true (by kernel_check_true)

private theorem move114982 : moveTest 114982 = true := by kernel_check_true
private theorem target114982 : target (flat 114982) = 50203 := of_decide_eq_true (by kernel_check_true)

private theorem move114983 : moveTest 114983 = true := by kernel_check_true
private theorem target114983 : target (flat 114983) = 50180 := of_decide_eq_true (by kernel_check_true)

private theorem move114984 : moveTest 114984 = true := by kernel_check_true
private theorem target114984 : target (flat 114984) = 50200 := of_decide_eq_true (by kernel_check_true)

private theorem move114985 : moveTest 114985 = true := by kernel_check_true
private theorem target114985 : target (flat 114985) = 50182 := of_decide_eq_true (by kernel_check_true)

private theorem move114986 : moveTest 114986 = true := by kernel_check_true
private theorem target114986 : target (flat 114986) = 50184 := of_decide_eq_true (by kernel_check_true)

private theorem move114987 : moveTest 114987 = true := by kernel_check_true
private theorem target114987 : target (flat 114987) = 50200 := of_decide_eq_true (by kernel_check_true)

private theorem move114988 : moveTest 114988 = true := by kernel_check_true
private theorem target114988 : target (flat 114988) = 50180 := of_decide_eq_true (by kernel_check_true)

private theorem move114989 : moveTest 114989 = true := by kernel_check_true
private theorem target114989 : target (flat 114989) = 50203 := of_decide_eq_true (by kernel_check_true)

private theorem move114990 : moveTest 114990 = true := by kernel_check_true
private theorem target114990 : target (flat 114990) = 50185 := of_decide_eq_true (by kernel_check_true)

private theorem move114991 : moveTest 114991 = true := by kernel_check_true
private theorem target114991 : target (flat 114991) = 50169 := of_decide_eq_true (by kernel_check_true)

private theorem move114992 : moveTest 114992 = true := by kernel_check_true
private theorem target114992 : target (flat 114992) = 50168 := of_decide_eq_true (by kernel_check_true)

private theorem move114993 : moveTest 114993 = true := by kernel_check_true
private theorem target114993 : target (flat 114993) = 50188 := of_decide_eq_true (by kernel_check_true)

private theorem move114994 : moveTest 114994 = true := by kernel_check_true
private theorem target114994 : target (flat 114994) = 50168 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 114979 ≤ a) (hi : a < 114995) :
    CheckedAddress a := by
  have choice : a = 114979 ∨ a = 114980 ∨ a = 114981 ∨ a = 114982 ∨ a = 114983 ∨ a = 114984 ∨ a = 114985 ∨ a = 114986 ∨ a = 114987 ∨ a = 114988 ∨ a = 114989 ∨ a = 114990 ∨ a = 114991 ∨ a = 114992 ∨ a = 114993 ∨ a = 114994 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114979]
    exact ⟨move114979, price50186⟩
  · unfold CheckedAddress
    rw [target114980]
    exact ⟨move114980, price50182⟩
  · unfold CheckedAddress
    rw [target114981]
    exact ⟨move114981, price50184⟩
  · unfold CheckedAddress
    rw [target114982]
    exact ⟨move114982, price50203⟩
  · unfold CheckedAddress
    rw [target114983]
    exact ⟨move114983, price50180⟩
  · unfold CheckedAddress
    rw [target114984]
    exact ⟨move114984, price50200⟩
  · unfold CheckedAddress
    rw [target114985]
    exact ⟨move114985, price50182⟩
  · unfold CheckedAddress
    rw [target114986]
    exact ⟨move114986, price50184⟩
  · unfold CheckedAddress
    rw [target114987]
    exact ⟨move114987, price50200⟩
  · unfold CheckedAddress
    rw [target114988]
    exact ⟨move114988, price50180⟩
  · unfold CheckedAddress
    rw [target114989]
    exact ⟨move114989, price50203⟩
  · unfold CheckedAddress
    rw [target114990]
    exact ⟨move114990, price50185⟩
  · unfold CheckedAddress
    rw [target114991]
    exact ⟨move114991, price50169⟩
  · unfold CheckedAddress
    rw [target114992]
    exact ⟨move114992, price50168⟩
  · unfold CheckedAddress
    rw [target114993]
    exact ⟨move114993, price50188⟩
  · unfold CheckedAddress
    rw [target114994]
    exact ⟨move114994, price50168⟩

end Levine.RankThreeLowCharts.Chart1472
