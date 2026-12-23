import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86977 : moveTest 86977 = true := by kernel_check_true
private theorem target86977 : target (flat 86977) = 35400 := of_decide_eq_true (by kernel_check_true)

private theorem move86978 : moveTest 86978 = true := by kernel_check_true
private theorem target86978 : target (flat 86978) = 35400 := of_decide_eq_true (by kernel_check_true)

private theorem move86979 : moveTest 86979 = true := by kernel_check_true
private theorem target86979 : target (flat 86979) = 35397 := of_decide_eq_true (by kernel_check_true)

private theorem move86980 : moveTest 86980 = true := by kernel_check_true
private theorem target86980 : target (flat 86980) = 35397 := of_decide_eq_true (by kernel_check_true)

private theorem move86981 : moveTest 86981 = true := by kernel_check_true
private theorem target86981 : target (flat 86981) = 35342 := of_decide_eq_true (by kernel_check_true)

private theorem move86982 : moveTest 86982 = true := by kernel_check_true
private theorem target86982 : target (flat 86982) = 35345 := of_decide_eq_true (by kernel_check_true)

private theorem move86983 : moveTest 86983 = true := by kernel_check_true
private theorem target86983 : target (flat 86983) = 35345 := of_decide_eq_true (by kernel_check_true)

private theorem move86984 : moveTest 86984 = true := by kernel_check_true
private theorem target86984 : target (flat 86984) = 35342 := of_decide_eq_true (by kernel_check_true)

private theorem move86985 : moveTest 86985 = true := by kernel_check_true
private theorem target86985 : target (flat 86985) = 35379 := of_decide_eq_true (by kernel_check_true)

private theorem move86986 : moveTest 86986 = true := by kernel_check_true
private theorem target86986 : target (flat 86986) = 35346 := of_decide_eq_true (by kernel_check_true)

private theorem move86987 : moveTest 86987 = true := by kernel_check_true
private theorem target86987 : target (flat 86987) = 35377 := of_decide_eq_true (by kernel_check_true)

private theorem move86988 : moveTest 86988 = true := by kernel_check_true
private theorem target86988 : target (flat 86988) = 35367 := of_decide_eq_true (by kernel_check_true)

private theorem move86989 : moveTest 86989 = true := by kernel_check_true
private theorem target86989 : target (flat 86989) = 35366 := of_decide_eq_true (by kernel_check_true)

private theorem move86990 : moveTest 86990 = true := by kernel_check_true
private theorem target86990 : target (flat 86990) = 35380 := of_decide_eq_true (by kernel_check_true)

private theorem move86991 : moveTest 86991 = true := by kernel_check_true
private theorem target86991 : target (flat 86991) = 35364 := of_decide_eq_true (by kernel_check_true)

private theorem move86992 : moveTest 86992 = true := by kernel_check_true
private theorem target86992 : target (flat 86992) = 35344 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 86977 ≤ a) (hi : a < 86993) :
    CheckedAddress a := by
  have choice : a = 86977 ∨ a = 86978 ∨ a = 86979 ∨ a = 86980 ∨ a = 86981 ∨ a = 86982 ∨ a = 86983 ∨ a = 86984 ∨ a = 86985 ∨ a = 86986 ∨ a = 86987 ∨ a = 86988 ∨ a = 86989 ∨ a = 86990 ∨ a = 86991 ∨ a = 86992 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86977]
    exact ⟨move86977, price35400⟩
  · unfold CheckedAddress
    rw [target86978]
    exact ⟨move86978, price35400⟩
  · unfold CheckedAddress
    rw [target86979]
    exact ⟨move86979, price35397⟩
  · unfold CheckedAddress
    rw [target86980]
    exact ⟨move86980, price35397⟩
  · unfold CheckedAddress
    rw [target86981]
    exact ⟨move86981, price35342⟩
  · unfold CheckedAddress
    rw [target86982]
    exact ⟨move86982, price35345⟩
  · unfold CheckedAddress
    rw [target86983]
    exact ⟨move86983, price35345⟩
  · unfold CheckedAddress
    rw [target86984]
    exact ⟨move86984, price35342⟩
  · unfold CheckedAddress
    rw [target86985]
    exact ⟨move86985, price35379⟩
  · unfold CheckedAddress
    rw [target86986]
    exact ⟨move86986, price35346⟩
  · unfold CheckedAddress
    rw [target86987]
    exact ⟨move86987, price35377⟩
  · unfold CheckedAddress
    rw [target86988]
    exact ⟨move86988, price35367⟩
  · unfold CheckedAddress
    rw [target86989]
    exact ⟨move86989, price35366⟩
  · unfold CheckedAddress
    rw [target86990]
    exact ⟨move86990, price35380⟩
  · unfold CheckedAddress
    rw [target86991]
    exact ⟨move86991, price35364⟩
  · unfold CheckedAddress
    rw [target86992]
    exact ⟨move86992, price35344⟩

end Levine.RankThreeLowCharts.Chart624
