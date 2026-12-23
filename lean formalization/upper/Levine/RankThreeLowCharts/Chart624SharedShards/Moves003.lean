import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87025 : moveTest 87025 = true := by kernel_check_true
private theorem target87025 : target (flat 87025) = 35408 := of_decide_eq_true (by kernel_check_true)

private theorem move87026 : moveTest 87026 = true := by kernel_check_true
private theorem target87026 : target (flat 87026) = 35402 := of_decide_eq_true (by kernel_check_true)

private theorem move87027 : moveTest 87027 = true := by kernel_check_true
private theorem target87027 : target (flat 87027) = 35408 := of_decide_eq_true (by kernel_check_true)

private theorem move87028 : moveTest 87028 = true := by kernel_check_true
private theorem target87028 : target (flat 87028) = 35402 := of_decide_eq_true (by kernel_check_true)

private theorem move87029 : moveTest 87029 = true := by kernel_check_true
private theorem target87029 : target (flat 87029) = 35409 := of_decide_eq_true (by kernel_check_true)

private theorem move87030 : moveTest 87030 = true := by kernel_check_true
private theorem target87030 : target (flat 87030) = 35406 := of_decide_eq_true (by kernel_check_true)

private theorem move87031 : moveTest 87031 = true := by kernel_check_true
private theorem target87031 : target (flat 87031) = 35358 := of_decide_eq_true (by kernel_check_true)

private theorem move87032 : moveTest 87032 = true := by kernel_check_true
private theorem target87032 : target (flat 87032) = 35384 := of_decide_eq_true (by kernel_check_true)

private theorem move87033 : moveTest 87033 = true := by kernel_check_true
private theorem target87033 : target (flat 87033) = 35373 := of_decide_eq_true (by kernel_check_true)

private theorem move87034 : moveTest 87034 = true := by kernel_check_true
private theorem target87034 : target (flat 87034) = 35384 := of_decide_eq_true (by kernel_check_true)

private theorem move87035 : moveTest 87035 = true := by kernel_check_true
private theorem target87035 : target (flat 87035) = 35373 := of_decide_eq_true (by kernel_check_true)

private theorem move87036 : moveTest 87036 = true := by kernel_check_true
private theorem target87036 : target (flat 87036) = 35358 := of_decide_eq_true (by kernel_check_true)

private theorem move87037 : moveTest 87037 = true := by kernel_check_true
private theorem target87037 : target (flat 87037) = 35404 := of_decide_eq_true (by kernel_check_true)

private theorem move87038 : moveTest 87038 = true := by kernel_check_true
private theorem target87038 : target (flat 87038) = 35404 := of_decide_eq_true (by kernel_check_true)

private theorem move87039 : moveTest 87039 = true := by kernel_check_true
private theorem target87039 : target (flat 87039) = 35356 := of_decide_eq_true (by kernel_check_true)

private theorem move87040 : moveTest 87040 = true := by kernel_check_true
private theorem target87040 : target (flat 87040) = 35354 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 87025 ≤ a) (hi : a < 87041) :
    CheckedAddress a := by
  have choice : a = 87025 ∨ a = 87026 ∨ a = 87027 ∨ a = 87028 ∨ a = 87029 ∨ a = 87030 ∨ a = 87031 ∨ a = 87032 ∨ a = 87033 ∨ a = 87034 ∨ a = 87035 ∨ a = 87036 ∨ a = 87037 ∨ a = 87038 ∨ a = 87039 ∨ a = 87040 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87025]
    exact ⟨move87025, price35408⟩
  · unfold CheckedAddress
    rw [target87026]
    exact ⟨move87026, price35402⟩
  · unfold CheckedAddress
    rw [target87027]
    exact ⟨move87027, price35408⟩
  · unfold CheckedAddress
    rw [target87028]
    exact ⟨move87028, price35402⟩
  · unfold CheckedAddress
    rw [target87029]
    exact ⟨move87029, price35409⟩
  · unfold CheckedAddress
    rw [target87030]
    exact ⟨move87030, price35406⟩
  · unfold CheckedAddress
    rw [target87031]
    exact ⟨move87031, price35358⟩
  · unfold CheckedAddress
    rw [target87032]
    exact ⟨move87032, price35384⟩
  · unfold CheckedAddress
    rw [target87033]
    exact ⟨move87033, price35373⟩
  · unfold CheckedAddress
    rw [target87034]
    exact ⟨move87034, price35384⟩
  · unfold CheckedAddress
    rw [target87035]
    exact ⟨move87035, price35373⟩
  · unfold CheckedAddress
    rw [target87036]
    exact ⟨move87036, price35358⟩
  · unfold CheckedAddress
    rw [target87037]
    exact ⟨move87037, price35404⟩
  · unfold CheckedAddress
    rw [target87038]
    exact ⟨move87038, price35404⟩
  · unfold CheckedAddress
    rw [target87039]
    exact ⟨move87039, price35356⟩
  · unfold CheckedAddress
    rw [target87040]
    exact ⟨move87040, price35354⟩

end Levine.RankThreeLowCharts.Chart624
