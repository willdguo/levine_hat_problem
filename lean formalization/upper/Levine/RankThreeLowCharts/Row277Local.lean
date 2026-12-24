import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart277PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart277PublishedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0277

namespace Levine.RankThreeLowCharts.Chart277
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 277 0 = 56715 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 277 = 56767 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 277 id < 116067)
    (h : address 277 id < RankThreeLowData.upper 277) :
    moveTest (address 277 id) = true ∧
    let t := target (flat (address 277 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 277 id = address 277 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 56715 = true ∧ _
    rw [target56715]
    exact ⟨move56715, price18810⟩
  · change moveTest 56716 = true ∧ _
    rw [target56716]
    exact ⟨move56716, price18810⟩
  · change moveTest 56717 = true ∧ _
    rw [target56717]
    exact ⟨move56717, price18806⟩
  · change moveTest 56718 = true ∧ _
    rw [target56718]
    exact ⟨move56718, price18803⟩
  · change moveTest 56719 = true ∧ _
    rw [target56719]
    exact ⟨move56719, price18804⟩
  · change moveTest 56720 = true ∧ _
    rw [target56720]
    exact ⟨move56720, price18801⟩
  · change moveTest 56721 = true ∧ _
    rw [target56721]
    exact ⟨move56721, price18797⟩
  · change moveTest 56722 = true ∧ _
    rw [target56722]
    exact ⟨move56722, price18798⟩
  · change moveTest 56723 = true ∧ _
    rw [target56723]
    exact ⟨move56723, price18817⟩
  · change moveTest 56724 = true ∧ _
    rw [target56724]
    exact ⟨move56724, price18800⟩
  · change moveTest 56725 = true ∧ _
    rw [target56725]
    exact ⟨move56725, price18809⟩
  · change moveTest 56726 = true ∧ _
    rw [target56726]
    exact ⟨move56726, price18820⟩
  · change moveTest 56727 = true ∧ _
    rw [target56727]
    exact ⟨move56727, price18807⟩
  · change moveTest 56728 = true ∧ _
    rw [target56728]
    exact ⟨move56728, price18814⟩
  · change moveTest 56729 = true ∧ _
    rw [target56729]
    exact ⟨move56729, price18822⟩
  · change moveTest 56730 = true ∧ _
    rw [target56730]
    exact ⟨move56730, price18816⟩
  · change moveTest 56731 = true ∧ _
    rw [target56731]
    exact ⟨move56731, price18815⟩
  · change moveTest 56732 = true ∧ _
    rw [target56732]
    exact ⟨move56732, price18815⟩
  · change moveTest 56733 = true ∧ _
    rw [target56733]
    exact ⟨move56733, price18819⟩
  · change moveTest 56734 = true ∧ _
    rw [target56734]
    exact ⟨move56734, price18808⟩
  · change moveTest 56735 = true ∧ _
    rw [target56735]
    exact ⟨move56735, price18808⟩
  · change moveTest 56736 = true ∧ _
    rw [target56736]
    exact ⟨move56736, price18818⟩
  · change moveTest 56737 = true ∧ _
    rw [target56737]
    exact ⟨move56737, price18799⟩
  · change moveTest 56738 = true ∧ _
    rw [target56738]
    exact ⟨move56738, price18799⟩
  · change moveTest 56739 = true ∧ _
    rw [target56739]
    exact ⟨move56739, price18818⟩
  · change moveTest 56740 = true ∧ _
    rw [target56740]
    exact ⟨move56740, price18819⟩
  · change moveTest 56741 = true ∧ _
    rw [target56741]
    exact ⟨move56741, price18806⟩
  · change moveTest 56742 = true ∧ _
    rw [target56742]
    exact ⟨move56742, price18816⟩
  · change moveTest 56743 = true ∧ _
    rw [target56743]
    exact ⟨move56743, price18822⟩
  · change moveTest 56744 = true ∧ _
    rw [target56744]
    exact ⟨move56744, price18814⟩
  · change moveTest 56745 = true ∧ _
    rw [target56745]
    exact ⟨move56745, price18804⟩
  · change moveTest 56746 = true ∧ _
    rw [target56746]
    exact ⟨move56746, price18807⟩
  · change moveTest 56747 = true ∧ _
    rw [target56747]
    exact ⟨move56747, price18820⟩
  · change moveTest 56748 = true ∧ _
    rw [target56748]
    exact ⟨move56748, price18809⟩
  · change moveTest 56749 = true ∧ _
    rw [target56749]
    exact ⟨move56749, price18800⟩
  · change moveTest 56750 = true ∧ _
    rw [target56750]
    exact ⟨move56750, price18798⟩
  · change moveTest 56751 = true ∧ _
    rw [target56751]
    exact ⟨move56751, price18817⟩
  · change moveTest 56752 = true ∧ _
    rw [target56752]
    exact ⟨move56752, price18797⟩
  · change moveTest 56753 = true ∧ _
    rw [target56753]
    exact ⟨move56753, price18801⟩
  · change moveTest 56754 = true ∧ _
    rw [target56754]
    exact ⟨move56754, price18803⟩
  · change moveTest 56755 = true ∧ _
    rw [target56755]
    exact ⟨move56755, price18811⟩
  · change moveTest 56756 = true ∧ _
    rw [target56756]
    exact ⟨move56756, price18821⟩
  · change moveTest 56757 = true ∧ _
    rw [target56757]
    exact ⟨move56757, price18813⟩
  · change moveTest 56758 = true ∧ _
    rw [target56758]
    exact ⟨move56758, price18802⟩
  · change moveTest 56759 = true ∧ _
    rw [target56759]
    exact ⟨move56759, price18805⟩
  · change moveTest 56760 = true ∧ _
    rw [target56760]
    exact ⟨move56760, price18812⟩
  · change moveTest 56761 = true ∧ _
    rw [target56761]
    exact ⟨move56761, price18812⟩
  · change moveTest 56762 = true ∧ _
    rw [target56762]
    exact ⟨move56762, price18805⟩
  · change moveTest 56763 = true ∧ _
    rw [target56763]
    exact ⟨move56763, price18802⟩
  · change moveTest 56764 = true ∧ _
    rw [target56764]
    exact ⟨move56764, price18813⟩
  · change moveTest 56765 = true ∧ _
    rw [target56765]
    exact ⟨move56765, price18821⟩
  · change moveTest 56766 = true ∧ _
    rw [target56766]
    exact ⟨move56766, price18811⟩

theorem checked277Local : Checked (Archive.basis 3 277) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row277.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 277 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal277
    (row277.sound (by decide) tags277 terminal277 replay277) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index277.hits (RankThreeLowData.stars 277) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index277.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 277 localChecks id ordered f high


#print axioms checked277Local

end Levine.RankThreeLowCharts.Chart277
