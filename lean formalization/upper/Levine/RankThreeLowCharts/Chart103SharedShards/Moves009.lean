import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34266 : moveTest 34266 = true := by kernel_check_true
private theorem target34266 : target (flat 34266) = 10879 := of_decide_eq_true (by kernel_check_true)

private theorem move34267 : moveTest 34267 = true := by kernel_check_true
private theorem target34267 : target (flat 34267) = 10879 := of_decide_eq_true (by kernel_check_true)

private theorem move34268 : moveTest 34268 = true := by kernel_check_true
private theorem target34268 : target (flat 34268) = 10929 := of_decide_eq_true (by kernel_check_true)

private theorem move34269 : moveTest 34269 = true := by kernel_check_true
private theorem target34269 : target (flat 34269) = 10929 := of_decide_eq_true (by kernel_check_true)

private theorem move34270 : moveTest 34270 = true := by kernel_check_true
private theorem target34270 : target (flat 34270) = 10908 := of_decide_eq_true (by kernel_check_true)

private theorem move34271 : moveTest 34271 = true := by kernel_check_true
private theorem target34271 : target (flat 34271) = 10909 := of_decide_eq_true (by kernel_check_true)

private theorem move34272 : moveTest 34272 = true := by kernel_check_true
private theorem target34272 : target (flat 34272) = 10861 := of_decide_eq_true (by kernel_check_true)

private theorem move34273 : moveTest 34273 = true := by kernel_check_true
private theorem target34273 : target (flat 34273) = 10881 := of_decide_eq_true (by kernel_check_true)

private theorem move34274 : moveTest 34274 = true := by kernel_check_true
private theorem target34274 : target (flat 34274) = 10881 := of_decide_eq_true (by kernel_check_true)

private theorem move34275 : moveTest 34275 = true := by kernel_check_true
private theorem target34275 : target (flat 34275) = 10930 := of_decide_eq_true (by kernel_check_true)

private theorem move34276 : moveTest 34276 = true := by kernel_check_true
private theorem target34276 : target (flat 34276) = 10910 := of_decide_eq_true (by kernel_check_true)

private theorem move34277 : moveTest 34277 = true := by kernel_check_true
private theorem target34277 : target (flat 34277) = 10910 := of_decide_eq_true (by kernel_check_true)

private theorem move34278 : moveTest 34278 = true := by kernel_check_true
private theorem target34278 : target (flat 34278) = 10909 := of_decide_eq_true (by kernel_check_true)

private theorem move34279 : moveTest 34279 = true := by kernel_check_true
private theorem target34279 : target (flat 34279) = 10861 := of_decide_eq_true (by kernel_check_true)

private theorem move34280 : moveTest 34280 = true := by kernel_check_true
private theorem target34280 : target (flat 34280) = 10881 := of_decide_eq_true (by kernel_check_true)

private theorem move34281 : moveTest 34281 = true := by kernel_check_true
private theorem target34281 : target (flat 34281) = 10881 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 34266 ≤ a) (hi : a < 34282) :
    CheckedAddress a := by
  have choice : a = 34266 ∨ a = 34267 ∨ a = 34268 ∨ a = 34269 ∨ a = 34270 ∨ a = 34271 ∨ a = 34272 ∨ a = 34273 ∨ a = 34274 ∨ a = 34275 ∨ a = 34276 ∨ a = 34277 ∨ a = 34278 ∨ a = 34279 ∨ a = 34280 ∨ a = 34281 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34266]
    exact ⟨move34266, price10879⟩
  · unfold CheckedAddress
    rw [target34267]
    exact ⟨move34267, price10879⟩
  · unfold CheckedAddress
    rw [target34268]
    exact ⟨move34268, price10929⟩
  · unfold CheckedAddress
    rw [target34269]
    exact ⟨move34269, price10929⟩
  · unfold CheckedAddress
    rw [target34270]
    exact ⟨move34270, price10908⟩
  · unfold CheckedAddress
    rw [target34271]
    exact ⟨move34271, price10909⟩
  · unfold CheckedAddress
    rw [target34272]
    exact ⟨move34272, price10861⟩
  · unfold CheckedAddress
    rw [target34273]
    exact ⟨move34273, price10881⟩
  · unfold CheckedAddress
    rw [target34274]
    exact ⟨move34274, price10881⟩
  · unfold CheckedAddress
    rw [target34275]
    exact ⟨move34275, price10930⟩
  · unfold CheckedAddress
    rw [target34276]
    exact ⟨move34276, price10910⟩
  · unfold CheckedAddress
    rw [target34277]
    exact ⟨move34277, price10910⟩
  · unfold CheckedAddress
    rw [target34278]
    exact ⟨move34278, price10909⟩
  · unfold CheckedAddress
    rw [target34279]
    exact ⟨move34279, price10861⟩
  · unfold CheckedAddress
    rw [target34280]
    exact ⟨move34280, price10881⟩
  · unfold CheckedAddress
    rw [target34281]
    exact ⟨move34281, price10881⟩

end Levine.RankThreeLowCharts.Chart103
