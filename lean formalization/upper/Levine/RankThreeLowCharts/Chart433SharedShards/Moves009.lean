import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move69014 : moveTest 69014 = true := by kernel_check_true
private theorem target69014 : target (flat 69014) = 24319 := of_decide_eq_true (by kernel_check_true)

private theorem move69015 : moveTest 69015 = true := by kernel_check_true
private theorem target69015 : target (flat 69015) = 24336 := of_decide_eq_true (by kernel_check_true)

private theorem move69016 : moveTest 69016 = true := by kernel_check_true
private theorem target69016 : target (flat 69016) = 24334 := of_decide_eq_true (by kernel_check_true)

private theorem move69017 : moveTest 69017 = true := by kernel_check_true
private theorem target69017 : target (flat 69017) = 24306 := of_decide_eq_true (by kernel_check_true)

private theorem move69018 : moveTest 69018 = true := by kernel_check_true
private theorem target69018 : target (flat 69018) = 24307 := of_decide_eq_true (by kernel_check_true)

private theorem move69019 : moveTest 69019 = true := by kernel_check_true
private theorem target69019 : target (flat 69019) = 24330 := of_decide_eq_true (by kernel_check_true)

private theorem move69020 : moveTest 69020 = true := by kernel_check_true
private theorem target69020 : target (flat 69020) = 24325 := of_decide_eq_true (by kernel_check_true)

private theorem move69021 : moveTest 69021 = true := by kernel_check_true
private theorem target69021 : target (flat 69021) = 24344 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 69014 ≤ a) (hi : a < 69022) :
    CheckedAddress a := by
  have choice : a = 69014 ∨ a = 69015 ∨ a = 69016 ∨ a = 69017 ∨ a = 69018 ∨ a = 69019 ∨ a = 69020 ∨ a = 69021 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target69014]
    exact ⟨move69014, price24319⟩
  · unfold CheckedAddress
    rw [target69015]
    exact ⟨move69015, price24336⟩
  · unfold CheckedAddress
    rw [target69016]
    exact ⟨move69016, price24334⟩
  · unfold CheckedAddress
    rw [target69017]
    exact ⟨move69017, price24306⟩
  · unfold CheckedAddress
    rw [target69018]
    exact ⟨move69018, price24307⟩
  · unfold CheckedAddress
    rw [target69019]
    exact ⟨move69019, price24330⟩
  · unfold CheckedAddress
    rw [target69020]
    exact ⟨move69020, price24325⟩
  · unfold CheckedAddress
    rw [target69021]
    exact ⟨move69021, price24344⟩

end Levine.RankThreeLowCharts.Chart433
