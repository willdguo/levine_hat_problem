import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27241 : moveTest 27241 = true := by kernel_check_true
private theorem target27241 : target (flat 27241) = 6480 := of_decide_eq_true (by kernel_check_true)

private theorem move27242 : moveTest 27242 = true := by kernel_check_true
private theorem target27242 : target (flat 27242) = 6525 := of_decide_eq_true (by kernel_check_true)

private theorem move27243 : moveTest 27243 = true := by kernel_check_true
private theorem target27243 : target (flat 27243) = 6507 := of_decide_eq_true (by kernel_check_true)

private theorem move27244 : moveTest 27244 = true := by kernel_check_true
private theorem target27244 : target (flat 27244) = 6513 := of_decide_eq_true (by kernel_check_true)

private theorem move27245 : moveTest 27245 = true := by kernel_check_true
private theorem target27245 : target (flat 27245) = 6480 := of_decide_eq_true (by kernel_check_true)

private theorem move27246 : moveTest 27246 = true := by kernel_check_true
private theorem target27246 : target (flat 27246) = 6525 := of_decide_eq_true (by kernel_check_true)

private theorem move27247 : moveTest 27247 = true := by kernel_check_true
private theorem target27247 : target (flat 27247) = 6504 := of_decide_eq_true (by kernel_check_true)

private theorem move27248 : moveTest 27248 = true := by kernel_check_true
private theorem target27248 : target (flat 27248) = 6483 := of_decide_eq_true (by kernel_check_true)

private theorem move27249 : moveTest 27249 = true := by kernel_check_true
private theorem target27249 : target (flat 27249) = 6528 := of_decide_eq_true (by kernel_check_true)

private theorem move27250 : moveTest 27250 = true := by kernel_check_true
private theorem target27250 : target (flat 27250) = 6474 := of_decide_eq_true (by kernel_check_true)

private theorem move27251 : moveTest 27251 = true := by kernel_check_true
private theorem target27251 : target (flat 27251) = 6519 := of_decide_eq_true (by kernel_check_true)

private theorem move27252 : moveTest 27252 = true := by kernel_check_true
private theorem target27252 : target (flat 27252) = 6495 := of_decide_eq_true (by kernel_check_true)

private theorem move27253 : moveTest 27253 = true := by kernel_check_true
private theorem target27253 : target (flat 27253) = 6487 := of_decide_eq_true (by kernel_check_true)

private theorem move27254 : moveTest 27254 = true := by kernel_check_true
private theorem target27254 : target (flat 27254) = 6532 := of_decide_eq_true (by kernel_check_true)

private theorem move27255 : moveTest 27255 = true := by kernel_check_true
private theorem target27255 : target (flat 27255) = 6510 := of_decide_eq_true (by kernel_check_true)

private theorem move27256 : moveTest 27256 = true := by kernel_check_true
private theorem target27256 : target (flat 27256) = 6516 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 27241 ≤ a) (hi : a < 27257) :
    CheckedAddress a := by
  have choice : a = 27241 ∨ a = 27242 ∨ a = 27243 ∨ a = 27244 ∨ a = 27245 ∨ a = 27246 ∨ a = 27247 ∨ a = 27248 ∨ a = 27249 ∨ a = 27250 ∨ a = 27251 ∨ a = 27252 ∨ a = 27253 ∨ a = 27254 ∨ a = 27255 ∨ a = 27256 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27241]
    exact ⟨move27241, price6480⟩
  · unfold CheckedAddress
    rw [target27242]
    exact ⟨move27242, price6525⟩
  · unfold CheckedAddress
    rw [target27243]
    exact ⟨move27243, price6507⟩
  · unfold CheckedAddress
    rw [target27244]
    exact ⟨move27244, price6513⟩
  · unfold CheckedAddress
    rw [target27245]
    exact ⟨move27245, price6480⟩
  · unfold CheckedAddress
    rw [target27246]
    exact ⟨move27246, price6525⟩
  · unfold CheckedAddress
    rw [target27247]
    exact ⟨move27247, price6504⟩
  · unfold CheckedAddress
    rw [target27248]
    exact ⟨move27248, price6483⟩
  · unfold CheckedAddress
    rw [target27249]
    exact ⟨move27249, price6528⟩
  · unfold CheckedAddress
    rw [target27250]
    exact ⟨move27250, price6474⟩
  · unfold CheckedAddress
    rw [target27251]
    exact ⟨move27251, price6519⟩
  · unfold CheckedAddress
    rw [target27252]
    exact ⟨move27252, price6495⟩
  · unfold CheckedAddress
    rw [target27253]
    exact ⟨move27253, price6487⟩
  · unfold CheckedAddress
    rw [target27254]
    exact ⟨move27254, price6532⟩
  · unfold CheckedAddress
    rw [target27255]
    exact ⟨move27255, price6510⟩
  · unfold CheckedAddress
    rw [target27256]
    exact ⟨move27256, price6516⟩

end Levine.RankThreeLowCharts.Chart61
