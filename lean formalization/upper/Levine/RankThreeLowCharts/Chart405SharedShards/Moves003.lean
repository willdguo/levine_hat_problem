import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67226 : moveTest 67226 = true := by kernel_check_true
private theorem target67226 : target (flat 67226) = 23748 := of_decide_eq_true (by kernel_check_true)

private theorem move67227 : moveTest 67227 = true := by kernel_check_true
private theorem target67227 : target (flat 67227) = 23754 := of_decide_eq_true (by kernel_check_true)

private theorem move67228 : moveTest 67228 = true := by kernel_check_true
private theorem target67228 : target (flat 67228) = 23738 := of_decide_eq_true (by kernel_check_true)

private theorem move67229 : moveTest 67229 = true := by kernel_check_true
private theorem target67229 : target (flat 67229) = 23761 := of_decide_eq_true (by kernel_check_true)

private theorem move67230 : moveTest 67230 = true := by kernel_check_true
private theorem target67230 : target (flat 67230) = 23784 := of_decide_eq_true (by kernel_check_true)

private theorem move67231 : moveTest 67231 = true := by kernel_check_true
private theorem target67231 : target (flat 67231) = 23773 := of_decide_eq_true (by kernel_check_true)

private theorem move67232 : moveTest 67232 = true := by kernel_check_true
private theorem target67232 : target (flat 67232) = 23753 := of_decide_eq_true (by kernel_check_true)

private theorem move67233 : moveTest 67233 = true := by kernel_check_true
private theorem target67233 : target (flat 67233) = 23752 := of_decide_eq_true (by kernel_check_true)

private theorem move67234 : moveTest 67234 = true := by kernel_check_true
private theorem target67234 : target (flat 67234) = 23747 := of_decide_eq_true (by kernel_check_true)

private theorem move67235 : moveTest 67235 = true := by kernel_check_true
private theorem target67235 : target (flat 67235) = 23741 := of_decide_eq_true (by kernel_check_true)

private theorem move67236 : moveTest 67236 = true := by kernel_check_true
private theorem target67236 : target (flat 67236) = 23767 := of_decide_eq_true (by kernel_check_true)

private theorem move67237 : moveTest 67237 = true := by kernel_check_true
private theorem target67237 : target (flat 67237) = 23776 := of_decide_eq_true (by kernel_check_true)

private theorem move67238 : moveTest 67238 = true := by kernel_check_true
private theorem target67238 : target (flat 67238) = 23779 := of_decide_eq_true (by kernel_check_true)

private theorem move67239 : moveTest 67239 = true := by kernel_check_true
private theorem target67239 : target (flat 67239) = 23766 := of_decide_eq_true (by kernel_check_true)

private theorem move67240 : moveTest 67240 = true := by kernel_check_true
private theorem target67240 : target (flat 67240) = 23782 := of_decide_eq_true (by kernel_check_true)

private theorem move67241 : moveTest 67241 = true := by kernel_check_true
private theorem target67241 : target (flat 67241) = 23789 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 67226 ≤ a) (hi : a < 67242) :
    CheckedAddress a := by
  have choice : a = 67226 ∨ a = 67227 ∨ a = 67228 ∨ a = 67229 ∨ a = 67230 ∨ a = 67231 ∨ a = 67232 ∨ a = 67233 ∨ a = 67234 ∨ a = 67235 ∨ a = 67236 ∨ a = 67237 ∨ a = 67238 ∨ a = 67239 ∨ a = 67240 ∨ a = 67241 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67226]
    exact ⟨move67226, price23748⟩
  · unfold CheckedAddress
    rw [target67227]
    exact ⟨move67227, price23754⟩
  · unfold CheckedAddress
    rw [target67228]
    exact ⟨move67228, price23738⟩
  · unfold CheckedAddress
    rw [target67229]
    exact ⟨move67229, price23761⟩
  · unfold CheckedAddress
    rw [target67230]
    exact ⟨move67230, price23784⟩
  · unfold CheckedAddress
    rw [target67231]
    exact ⟨move67231, price23773⟩
  · unfold CheckedAddress
    rw [target67232]
    exact ⟨move67232, price23753⟩
  · unfold CheckedAddress
    rw [target67233]
    exact ⟨move67233, price23752⟩
  · unfold CheckedAddress
    rw [target67234]
    exact ⟨move67234, price23747⟩
  · unfold CheckedAddress
    rw [target67235]
    exact ⟨move67235, price23741⟩
  · unfold CheckedAddress
    rw [target67236]
    exact ⟨move67236, price23767⟩
  · unfold CheckedAddress
    rw [target67237]
    exact ⟨move67237, price23776⟩
  · unfold CheckedAddress
    rw [target67238]
    exact ⟨move67238, price23779⟩
  · unfold CheckedAddress
    rw [target67239]
    exact ⟨move67239, price23766⟩
  · unfold CheckedAddress
    rw [target67240]
    exact ⟨move67240, price23782⟩
  · unfold CheckedAddress
    rw [target67241]
    exact ⟨move67241, price23789⟩

end Levine.RankThreeLowCharts.Chart405
