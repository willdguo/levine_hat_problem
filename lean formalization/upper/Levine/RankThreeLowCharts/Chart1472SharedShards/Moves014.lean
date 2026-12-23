import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114963 : moveTest 114963 = true := by kernel_check_true
private theorem target114963 : target (flat 114963) = 50147 := of_decide_eq_true (by kernel_check_true)

private theorem move114964 : moveTest 114964 = true := by kernel_check_true
private theorem target114964 : target (flat 114964) = 50201 := of_decide_eq_true (by kernel_check_true)

private theorem move114965 : moveTest 114965 = true := by kernel_check_true
private theorem target114965 : target (flat 114965) = 50198 := of_decide_eq_true (by kernel_check_true)

private theorem move114966 : moveTest 114966 = true := by kernel_check_true
private theorem target114966 : target (flat 114966) = 50163 := of_decide_eq_true (by kernel_check_true)

private theorem move114967 : moveTest 114967 = true := by kernel_check_true
private theorem target114967 : target (flat 114967) = 50161 := of_decide_eq_true (by kernel_check_true)

private theorem move114968 : moveTest 114968 = true := by kernel_check_true
private theorem target114968 : target (flat 114968) = 50199 := of_decide_eq_true (by kernel_check_true)

private theorem move114969 : moveTest 114969 = true := by kernel_check_true
private theorem target114969 : target (flat 114969) = 50202 := of_decide_eq_true (by kernel_check_true)

private theorem move114970 : moveTest 114970 = true := by kernel_check_true
private theorem target114970 : target (flat 114970) = 50156 := of_decide_eq_true (by kernel_check_true)

private theorem move114971 : moveTest 114971 = true := by kernel_check_true
private theorem target114971 : target (flat 114971) = 50154 := of_decide_eq_true (by kernel_check_true)

private theorem move114972 : moveTest 114972 = true := by kernel_check_true
private theorem target114972 : target (flat 114972) = 50152 := of_decide_eq_true (by kernel_check_true)

private theorem move114973 : moveTest 114973 = true := by kernel_check_true
private theorem target114973 : target (flat 114973) = 50205 := of_decide_eq_true (by kernel_check_true)

private theorem move114974 : moveTest 114974 = true := by kernel_check_true
private theorem target114974 : target (flat 114974) = 50204 := of_decide_eq_true (by kernel_check_true)

private theorem move114975 : moveTest 114975 = true := by kernel_check_true
private theorem target114975 : target (flat 114975) = 50170 := of_decide_eq_true (by kernel_check_true)

private theorem move114976 : moveTest 114976 = true := by kernel_check_true
private theorem target114976 : target (flat 114976) = 50166 := of_decide_eq_true (by kernel_check_true)

private theorem move114977 : moveTest 114977 = true := by kernel_check_true
private theorem target114977 : target (flat 114977) = 50167 := of_decide_eq_true (by kernel_check_true)

private theorem move114978 : moveTest 114978 = true := by kernel_check_true
private theorem target114978 : target (flat 114978) = 50171 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 114963 ≤ a) (hi : a < 114979) :
    CheckedAddress a := by
  have choice : a = 114963 ∨ a = 114964 ∨ a = 114965 ∨ a = 114966 ∨ a = 114967 ∨ a = 114968 ∨ a = 114969 ∨ a = 114970 ∨ a = 114971 ∨ a = 114972 ∨ a = 114973 ∨ a = 114974 ∨ a = 114975 ∨ a = 114976 ∨ a = 114977 ∨ a = 114978 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114963]
    exact ⟨move114963, price50147⟩
  · unfold CheckedAddress
    rw [target114964]
    exact ⟨move114964, price50201⟩
  · unfold CheckedAddress
    rw [target114965]
    exact ⟨move114965, price50198⟩
  · unfold CheckedAddress
    rw [target114966]
    exact ⟨move114966, price50163⟩
  · unfold CheckedAddress
    rw [target114967]
    exact ⟨move114967, price50161⟩
  · unfold CheckedAddress
    rw [target114968]
    exact ⟨move114968, price50199⟩
  · unfold CheckedAddress
    rw [target114969]
    exact ⟨move114969, price50202⟩
  · unfold CheckedAddress
    rw [target114970]
    exact ⟨move114970, price50156⟩
  · unfold CheckedAddress
    rw [target114971]
    exact ⟨move114971, price50154⟩
  · unfold CheckedAddress
    rw [target114972]
    exact ⟨move114972, price50152⟩
  · unfold CheckedAddress
    rw [target114973]
    exact ⟨move114973, price50205⟩
  · unfold CheckedAddress
    rw [target114974]
    exact ⟨move114974, price50204⟩
  · unfold CheckedAddress
    rw [target114975]
    exact ⟨move114975, price50170⟩
  · unfold CheckedAddress
    rw [target114976]
    exact ⟨move114976, price50166⟩
  · unfold CheckedAddress
    rw [target114977]
    exact ⟨move114977, price50167⟩
  · unfold CheckedAddress
    rw [target114978]
    exact ⟨move114978, price50171⟩

end Levine.RankThreeLowCharts.Chart1472
