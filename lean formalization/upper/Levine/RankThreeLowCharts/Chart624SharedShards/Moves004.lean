import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87041 : moveTest 87041 = true := by kernel_check_true
private theorem target87041 : target (flat 87041) = 35401 := of_decide_eq_true (by kernel_check_true)

private theorem move87042 : moveTest 87042 = true := by kernel_check_true
private theorem target87042 : target (flat 87042) = 35405 := of_decide_eq_true (by kernel_check_true)

private theorem move87043 : moveTest 87043 = true := by kernel_check_true
private theorem target87043 : target (flat 87043) = 35347 := of_decide_eq_true (by kernel_check_true)

private theorem move87044 : moveTest 87044 = true := by kernel_check_true
private theorem target87044 : target (flat 87044) = 35349 := of_decide_eq_true (by kernel_check_true)

private theorem move87045 : moveTest 87045 = true := by kernel_check_true
private theorem target87045 : target (flat 87045) = 35411 := of_decide_eq_true (by kernel_check_true)

private theorem move87046 : moveTest 87046 = true := by kernel_check_true
private theorem target87046 : target (flat 87046) = 35413 := of_decide_eq_true (by kernel_check_true)

private theorem move87047 : moveTest 87047 = true := by kernel_check_true
private theorem target87047 : target (flat 87047) = 35354 := of_decide_eq_true (by kernel_check_true)

private theorem move87048 : moveTest 87048 = true := by kernel_check_true
private theorem target87048 : target (flat 87048) = 35405 := of_decide_eq_true (by kernel_check_true)

private theorem move87049 : moveTest 87049 = true := by kernel_check_true
private theorem target87049 : target (flat 87049) = 35349 := of_decide_eq_true (by kernel_check_true)

private theorem move87050 : moveTest 87050 = true := by kernel_check_true
private theorem target87050 : target (flat 87050) = 35413 := of_decide_eq_true (by kernel_check_true)

private theorem move87051 : moveTest 87051 = true := by kernel_check_true
private theorem target87051 : target (flat 87051) = 35356 := of_decide_eq_true (by kernel_check_true)

private theorem move87052 : moveTest 87052 = true := by kernel_check_true
private theorem target87052 : target (flat 87052) = 35401 := of_decide_eq_true (by kernel_check_true)

private theorem move87053 : moveTest 87053 = true := by kernel_check_true
private theorem target87053 : target (flat 87053) = 35347 := of_decide_eq_true (by kernel_check_true)

private theorem move87054 : moveTest 87054 = true := by kernel_check_true
private theorem target87054 : target (flat 87054) = 35411 := of_decide_eq_true (by kernel_check_true)

private theorem move87055 : moveTest 87055 = true := by kernel_check_true
private theorem target87055 : target (flat 87055) = 35421 := of_decide_eq_true (by kernel_check_true)

private theorem move87056 : moveTest 87056 = true := by kernel_check_true
private theorem target87056 : target (flat 87056) = 35419 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 87041 ≤ a) (hi : a < 87057) :
    CheckedAddress a := by
  have choice : a = 87041 ∨ a = 87042 ∨ a = 87043 ∨ a = 87044 ∨ a = 87045 ∨ a = 87046 ∨ a = 87047 ∨ a = 87048 ∨ a = 87049 ∨ a = 87050 ∨ a = 87051 ∨ a = 87052 ∨ a = 87053 ∨ a = 87054 ∨ a = 87055 ∨ a = 87056 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87041]
    exact ⟨move87041, price35401⟩
  · unfold CheckedAddress
    rw [target87042]
    exact ⟨move87042, price35405⟩
  · unfold CheckedAddress
    rw [target87043]
    exact ⟨move87043, price35347⟩
  · unfold CheckedAddress
    rw [target87044]
    exact ⟨move87044, price35349⟩
  · unfold CheckedAddress
    rw [target87045]
    exact ⟨move87045, price35411⟩
  · unfold CheckedAddress
    rw [target87046]
    exact ⟨move87046, price35413⟩
  · unfold CheckedAddress
    rw [target87047]
    exact ⟨move87047, price35354⟩
  · unfold CheckedAddress
    rw [target87048]
    exact ⟨move87048, price35405⟩
  · unfold CheckedAddress
    rw [target87049]
    exact ⟨move87049, price35349⟩
  · unfold CheckedAddress
    rw [target87050]
    exact ⟨move87050, price35413⟩
  · unfold CheckedAddress
    rw [target87051]
    exact ⟨move87051, price35356⟩
  · unfold CheckedAddress
    rw [target87052]
    exact ⟨move87052, price35401⟩
  · unfold CheckedAddress
    rw [target87053]
    exact ⟨move87053, price35347⟩
  · unfold CheckedAddress
    rw [target87054]
    exact ⟨move87054, price35411⟩
  · unfold CheckedAddress
    rw [target87055]
    exact ⟨move87055, price35421⟩
  · unfold CheckedAddress
    rw [target87056]
    exact ⟨move87056, price35419⟩

end Levine.RankThreeLowCharts.Chart624
