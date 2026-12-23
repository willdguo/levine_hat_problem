import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56539 : moveTest 56539 = true := by kernel_check_true
private theorem target56539 : target (flat 56539) = 18714 := of_decide_eq_true (by kernel_check_true)

private theorem move56540 : moveTest 56540 = true := by kernel_check_true
private theorem target56540 : target (flat 56540) = 18720 := of_decide_eq_true (by kernel_check_true)

private theorem move56541 : moveTest 56541 = true := by kernel_check_true
private theorem target56541 : target (flat 56541) = 18747 := of_decide_eq_true (by kernel_check_true)

private theorem move56542 : moveTest 56542 = true := by kernel_check_true
private theorem target56542 : target (flat 56542) = 18752 := of_decide_eq_true (by kernel_check_true)

private theorem move56543 : moveTest 56543 = true := by kernel_check_true
private theorem target56543 : target (flat 56543) = 18742 := of_decide_eq_true (by kernel_check_true)

private theorem move56544 : moveTest 56544 = true := by kernel_check_true
private theorem target56544 : target (flat 56544) = 18757 := of_decide_eq_true (by kernel_check_true)

private theorem move56545 : moveTest 56545 = true := by kernel_check_true
private theorem target56545 : target (flat 56545) = 18726 := of_decide_eq_true (by kernel_check_true)

private theorem move56546 : moveTest 56546 = true := by kernel_check_true
private theorem target56546 : target (flat 56546) = 18758 := of_decide_eq_true (by kernel_check_true)

private theorem move56547 : moveTest 56547 = true := by kernel_check_true
private theorem target56547 : target (flat 56547) = 18744 := of_decide_eq_true (by kernel_check_true)

private theorem move56548 : moveTest 56548 = true := by kernel_check_true
private theorem target56548 : target (flat 56548) = 18753 := of_decide_eq_true (by kernel_check_true)

private theorem move56549 : moveTest 56549 = true := by kernel_check_true
private theorem target56549 : target (flat 56549) = 18751 := of_decide_eq_true (by kernel_check_true)

private theorem move56550 : moveTest 56550 = true := by kernel_check_true
private theorem target56550 : target (flat 56550) = 18795 := of_decide_eq_true (by kernel_check_true)

private theorem move56551 : moveTest 56551 = true := by kernel_check_true
private theorem target56551 : target (flat 56551) = 18745 := of_decide_eq_true (by kernel_check_true)

private theorem move56552 : moveTest 56552 = true := by kernel_check_true
private theorem target56552 : target (flat 56552) = 18792 := of_decide_eq_true (by kernel_check_true)

private theorem move56553 : moveTest 56553 = true := by kernel_check_true
private theorem target56553 : target (flat 56553) = 18717 := of_decide_eq_true (by kernel_check_true)

private theorem move56554 : moveTest 56554 = true := by kernel_check_true
private theorem target56554 : target (flat 56554) = 18756 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 56539 ≤ a) (hi : a < 56555) :
    CheckedAddress a := by
  have choice : a = 56539 ∨ a = 56540 ∨ a = 56541 ∨ a = 56542 ∨ a = 56543 ∨ a = 56544 ∨ a = 56545 ∨ a = 56546 ∨ a = 56547 ∨ a = 56548 ∨ a = 56549 ∨ a = 56550 ∨ a = 56551 ∨ a = 56552 ∨ a = 56553 ∨ a = 56554 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56539]
    exact ⟨move56539, price18714⟩
  · unfold CheckedAddress
    rw [target56540]
    exact ⟨move56540, price18720⟩
  · unfold CheckedAddress
    rw [target56541]
    exact ⟨move56541, price18747⟩
  · unfold CheckedAddress
    rw [target56542]
    exact ⟨move56542, price18752⟩
  · unfold CheckedAddress
    rw [target56543]
    exact ⟨move56543, price18742⟩
  · unfold CheckedAddress
    rw [target56544]
    exact ⟨move56544, price18757⟩
  · unfold CheckedAddress
    rw [target56545]
    exact ⟨move56545, price18726⟩
  · unfold CheckedAddress
    rw [target56546]
    exact ⟨move56546, price18758⟩
  · unfold CheckedAddress
    rw [target56547]
    exact ⟨move56547, price18744⟩
  · unfold CheckedAddress
    rw [target56548]
    exact ⟨move56548, price18753⟩
  · unfold CheckedAddress
    rw [target56549]
    exact ⟨move56549, price18751⟩
  · unfold CheckedAddress
    rw [target56550]
    exact ⟨move56550, price18795⟩
  · unfold CheckedAddress
    rw [target56551]
    exact ⟨move56551, price18745⟩
  · unfold CheckedAddress
    rw [target56552]
    exact ⟨move56552, price18792⟩
  · unfold CheckedAddress
    rw [target56553]
    exact ⟨move56553, price18717⟩
  · unfold CheckedAddress
    rw [target56554]
    exact ⟨move56554, price18756⟩

end Levine.RankThreeLowCharts.Chart276
