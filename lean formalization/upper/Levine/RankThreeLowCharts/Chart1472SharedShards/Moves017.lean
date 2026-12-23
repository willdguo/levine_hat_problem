import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115011 : moveTest 115011 = true := by kernel_check_true
private theorem target115011 : target (flat 115011) = 50183 := of_decide_eq_true (by kernel_check_true)

private theorem move115012 : moveTest 115012 = true := by kernel_check_true
private theorem target115012 : target (flat 115012) = 50181 := of_decide_eq_true (by kernel_check_true)

private theorem move115013 : moveTest 115013 = true := by kernel_check_true
private theorem target115013 : target (flat 115013) = 50160 := of_decide_eq_true (by kernel_check_true)

private theorem move115014 : moveTest 115014 = true := by kernel_check_true
private theorem target115014 : target (flat 115014) = 50164 := of_decide_eq_true (by kernel_check_true)

private theorem move115015 : moveTest 115015 = true := by kernel_check_true
private theorem target115015 : target (flat 115015) = 50150 := of_decide_eq_true (by kernel_check_true)

private theorem move115016 : moveTest 115016 = true := by kernel_check_true
private theorem target115016 : target (flat 115016) = 50155 := of_decide_eq_true (by kernel_check_true)

private theorem move115017 : moveTest 115017 = true := by kernel_check_true
private theorem target115017 : target (flat 115017) = 50143 := of_decide_eq_true (by kernel_check_true)

private theorem move115018 : moveTest 115018 = true := by kernel_check_true
private theorem target115018 : target (flat 115018) = 50142 := of_decide_eq_true (by kernel_check_true)

private theorem move115019 : moveTest 115019 = true := by kernel_check_true
private theorem target115019 : target (flat 115019) = 50142 := of_decide_eq_true (by kernel_check_true)

private theorem move115020 : moveTest 115020 = true := by kernel_check_true
private theorem target115020 : target (flat 115020) = 50143 := of_decide_eq_true (by kernel_check_true)

private theorem move115021 : moveTest 115021 = true := by kernel_check_true
private theorem target115021 : target (flat 115021) = 50141 := of_decide_eq_true (by kernel_check_true)

private theorem move115022 : moveTest 115022 = true := by kernel_check_true
private theorem target115022 : target (flat 115022) = 50141 := of_decide_eq_true (by kernel_check_true)

private theorem move115023 : moveTest 115023 = true := by kernel_check_true
private theorem target115023 : target (flat 115023) = 50196 := of_decide_eq_true (by kernel_check_true)

private theorem move115024 : moveTest 115024 = true := by kernel_check_true
private theorem target115024 : target (flat 115024) = 50196 := of_decide_eq_true (by kernel_check_true)

private theorem move115025 : moveTest 115025 = true := by kernel_check_true
private theorem target115025 : target (flat 115025) = 50195 := of_decide_eq_true (by kernel_check_true)

private theorem move115026 : moveTest 115026 = true := by kernel_check_true
private theorem target115026 : target (flat 115026) = 50179 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 115011 ≤ a) (hi : a < 115027) :
    CheckedAddress a := by
  have choice : a = 115011 ∨ a = 115012 ∨ a = 115013 ∨ a = 115014 ∨ a = 115015 ∨ a = 115016 ∨ a = 115017 ∨ a = 115018 ∨ a = 115019 ∨ a = 115020 ∨ a = 115021 ∨ a = 115022 ∨ a = 115023 ∨ a = 115024 ∨ a = 115025 ∨ a = 115026 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115011]
    exact ⟨move115011, price50183⟩
  · unfold CheckedAddress
    rw [target115012]
    exact ⟨move115012, price50181⟩
  · unfold CheckedAddress
    rw [target115013]
    exact ⟨move115013, price50160⟩
  · unfold CheckedAddress
    rw [target115014]
    exact ⟨move115014, price50164⟩
  · unfold CheckedAddress
    rw [target115015]
    exact ⟨move115015, price50150⟩
  · unfold CheckedAddress
    rw [target115016]
    exact ⟨move115016, price50155⟩
  · unfold CheckedAddress
    rw [target115017]
    exact ⟨move115017, price50143⟩
  · unfold CheckedAddress
    rw [target115018]
    exact ⟨move115018, price50142⟩
  · unfold CheckedAddress
    rw [target115019]
    exact ⟨move115019, price50142⟩
  · unfold CheckedAddress
    rw [target115020]
    exact ⟨move115020, price50143⟩
  · unfold CheckedAddress
    rw [target115021]
    exact ⟨move115021, price50141⟩
  · unfold CheckedAddress
    rw [target115022]
    exact ⟨move115022, price50141⟩
  · unfold CheckedAddress
    rw [target115023]
    exact ⟨move115023, price50196⟩
  · unfold CheckedAddress
    rw [target115024]
    exact ⟨move115024, price50196⟩
  · unfold CheckedAddress
    rw [target115025]
    exact ⟨move115025, price50195⟩
  · unfold CheckedAddress
    rw [target115026]
    exact ⟨move115026, price50179⟩

end Levine.RankThreeLowCharts.Chart1472
